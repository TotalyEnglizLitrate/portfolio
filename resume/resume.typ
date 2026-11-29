// PDF build of the resume. Layout: layout-pdf.typ. Section order and spacing
// live in the content files; this file picks which one to build:
//   --input variant=tech|non-tech   (default: non-tech)
//   --input icons=true|false        (default: true)
#import "content.typ": resume as resume-tech
#import "content-nt.typ": resume as resume-non-tech
#import "layout-pdf.typ": layout, setup
#import "icons-pdf.typ": with-icons

#let variant = sys.inputs.at("variant", default: "non-tech")
#let icons = sys.inputs.at("icons", default: "true") == "true"
#let resume = if variant == "tech" { resume-tech } else { resume-non-tech }

#show: setup
#if icons { with-icons(resume(layout)) } else { resume(layout) }
