# SPDX-License-Identifier: MIT
# Find all .typ files in content/ that don't start with an underscore in their path
TYP_FILES := $(shell find content -name '*.typ' -not -path '*/_*')

# The Cool stuff index lists pages from _pages.typ and reads each page's title
# and summary from its index.typ, so rebuild it when any of them change.
_site/cool-stuff/index.html: content/cool-stuff/_pages.typ $(wildcard content/cool-stuff/*/index.typ)

# The resume page renders resume/*.typ and the shared icon code, so rebuild it
# when any of them change.
_site/resume/index.html: $(wildcard resume/*.typ) link-icons.typ config.typ

# Generate corresponding HTML file paths in _site/
HTML_FILES := $(patsubst content/%.typ,_site/%.html,$(TYP_FILES))

# Pages are built as <dir>/index.html and served at /<dir>/. Cloudflare answers
# /<dir> with a redirect to /<dir>/ unless a <dir>.html file exists, in which
# case it serves that directly. So emit a copy of each page at <dir>.html:
# /<dir> and /<dir>/ both return 200 with no redirect, and the canonical tag
# (always the trailing-slash URL) tells search engines which one to index.
# The homepage and 404 need no copy. The copies are not listed in the sitemap.
SLASHLESS_FILES := $(patsubst %/index.html,%.html,$(filter-out _site/index.html,$(filter %/index.html,$(HTML_FILES))))

_site/%.html: _site/%/index.html
	@cp $< $@

# The main target 'html' depends on all generated HTML files and assets
html: $(HTML_FILES) $(SLASHLESS_FILES) _site/sitemap.xml assets resume

# URL path of a built page: _site/projects/index.html -> /projects/,
# _site/404.html -> /404.html
urlpath = $(patsubst %index.html,%,$(patsubst _site/%,/%,$(1)))

# sitemap.xml lists every page except the 404 and the resume (disallowed in robots.txt).
_site/sitemap.xml: $(HTML_FILES)
	@{ echo '<?xml version="1.0" encoding="UTF-8"?>'; \
	  echo '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">'; \
	  for f in $(filter-out _site/404.html _site/resume/index.html,$(HTML_FILES)); do \
	    echo "  <url><loc>https://engliz.dev$$(echo $$f | sed -e 's#^_site##' -e 's#index\.html$$##')</loc></url>"; \
	  done; \
	  echo '</urlset>'; } > $@

# Pattern rule to compile .typ files to .html files
# $< is the first prerequisite (the .typ file)
# $@ is the target (the .html file)
# $(@D) is the directory part of the target
_site/%.html: content/%.typ
	@mkdir -p $(@D)
	typst compile --root .. --features html --format html \
		--input path=$(call urlpath,$@) $< $@
	@# Tufte emits the nav links with no whitespace between them, so text browsers
	@# (lynx, w3m) run them together; add a space (invisible in the flex layout).
	@sed -i 's#</a><a href#</a> <a href#g' $@

assets:
	@mkdir -p _site/assets
	@cp -r assets/* _site/assets/
	@# Root-level files (favicon.ico etc.) that browsers look for at /
	@cp -r static/* _site/

# Latin Modern fonts for the resume PDF (GUST Font License). They aren't kept
# in git; they're downloaded on demand into fonts/ and verified against
# fonts.sha256, so a bad mirror or a changed file can't alter the PDF.
# Mirrors are tried in order; mirrors.ctan.org redirects to a random mirror,
# so it goes last.
CTAN_LM := fonts/lm/fonts/opentype/public/lm
FONT_MIRRORS := https://ctan.math.illinois.edu/$(CTAN_LM) \
                https://mirrors.mit.edu/CTAN/$(CTAN_LM) \
                https://mirror.las.iastate.edu/CTAN/$(CTAN_LM) \
                https://mirrors.ctan.org/$(CTAN_LM)
FONT_NAMES := lmroman12-bold lmroman8-bold lmroman8-italic lmroman8-regular \
              lmroman9-bold lmroman9-italic lmroman9-regular lmromancaps10-regular
FONT_FILES := $(addprefix fonts/,$(addsuffix .otf,$(FONT_NAMES)))

fonts/%.otf:
	@mkdir -p fonts
	@want=$$(awk -v f="$@" '$$2==f {print $$1}' fonts.sha256); \
	for base in $(FONT_MIRRORS); do \
	  echo "fetching $* from $$base"; \
	  if curl -fsSL --retry 3 --max-time 120 -o "$@.tmp" "$$base/$*.otf" \
	     && [ "$$(sha256sum "$@.tmp" | cut -d' ' -f1)" = "$$want" ]; then \
	    mv "$@.tmp" "$@" && exit 0; \
	  fi; \
	  echo "  failed, trying the next mirror" >&2; \
	done; \
	rm -f "$@.tmp"; echo "could not download $@ from any mirror" >&2; exit 1

fonts: $(FONT_FILES)

# Build the one-page resume PDFs into build/resumes/ (gitignored). Only
# resume.pdf (plain-language version with link icons) is copied into the site;
# the others (no icons, tech, tech without icons) are for sending out directly.
RESUME_DIR := build/resumes
RESUME_PDFS := resume resume-no-icons resume-tech resume-tech-no-icons
RESUME_SRC := $(wildcard resume/*.typ) link-icons.typ

define resume_rule
$(RESUME_DIR)/$(1).pdf: $$(RESUME_SRC) $$(FONT_FILES)
	@mkdir -p $$(@D)
	typst compile --root . --font-path fonts --input variant=$(2) --input icons=$(3) resume/resume.typ $$@
endef
$(eval $(call resume_rule,resume,non-tech,true))
$(eval $(call resume_rule,resume-no-icons,non-tech,false))
$(eval $(call resume_rule,resume-tech,tech,true))
$(eval $(call resume_rule,resume-tech-no-icons,tech,false))

_site/assets/resume.pdf: $(RESUME_DIR)/resume.pdf
	@mkdir -p $(@D)
	@cp $< $@

resume: $(addprefix $(RESUME_DIR)/,$(addsuffix .pdf,$(RESUME_PDFS))) _site/assets/resume.pdf

# Rebuild the link-preview image (static/og.png) from scripts/og.typ. The PNG is
# committed, so the normal build doesn't need this; run it after editing the source.
og:
	typst compile --format png --ppi 72 scripts/og.typ static/og.png

# A clean rule to remove generated files
clean:
	rm -rf _site/* build

.PHONY: html clean assets resume fonts og
