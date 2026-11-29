#import "../../config.typ": template, tufted
#import "../../resume/content-nt.typ": resume
#import "../../resume/layout-html.typ": layout
#import "../../link-icons.typ": with-icons
#show: template.with(title: "Resume", reserved: true, description: "My resume: education, experience and skills.")

#link("../assets/resume.pdf")[Download as PDF]

#with-icons(resume(layout))
