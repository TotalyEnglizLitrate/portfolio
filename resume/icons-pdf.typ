// Link icons for the PDF resume (the web uses link-icons.typ, which emits
// inline <svg>; PDF needs real images). Shares the icon shapes and the
// destination -> icon mapping with the web version.
//   #show: with-icons
#import "../link-icons.typ": filled-kinds, icon-kind, icon-paths, strip-domain

#let shape-string(shape) = {
  let attrs = shape
    .pairs()
    .filter(p => p.at(0) != "tag")
    .map(p => p.at(0) + "=\"" + str(p.at(1)) + "\"")
    .join(" ")
  "<" + str(shape.at("tag")) + " " + attrs + "/>"
}

#let svg-for(kind) = {
  let filled = kind in filled-kinds
  let shapes = icon-paths
    .at(kind)
    .map(shape-string)
    .join()
  (
    "<svg xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 24 24\" fill=\""
      + (if filled { "black" } else { "none" })
      + "\" stroke=\""
      + (if filled { "none" } else { "black" })
      + "\" stroke-width=\"2\" stroke-linecap=\"round\" stroke-linejoin=\"round\">"
      + shapes
      + "</svg>"
  )
}

#let icon(kind) = box(
  baseline: 15%,
  height: 0.95em,
  image(bytes(svg-for(kind)), format: "svg", height: 100%),
)

#let kind-has-icon(dest) = icon-kind(dest) in icon-paths

#let with-icons(body) = {
  // The output below is itself a link, so skip links that already start
  // with an icon box instead of recursing.
  let done(it) = it.body.has("children") and it.body.children.first().func() == box
  show link: it => if type(it.dest) == str and kind-has-icon(it.dest) and not done(it) {
    let kind = icon-kind(it.dest)
    link(it.dest)[#icon(kind)#h(0.25em)#strip-domain(kind, it.body)]
  } else { it }
  body
}
