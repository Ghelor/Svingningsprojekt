#set document(title: "Svingninger", author: "Holger, Sebastian, Liv, Casper, Nicole")
#set page(
  paper: "a4",
  margin: 3cm,
  footer: context align(center)[#counter(page).display()],
)
#set text(font: "Libertinus Serif", size: 10pt, lang: "en")
#set par(leading: 0.55em, justify: true)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")

#include "frontmatter/forside.typ"
#pagebreak()

#set page(numbering: "i")
#heading(level: 1, numbering: none)[Abstract]

Vi skal huske alt det her

Forside \
Evt. forord \
Indholdsfortegnelse \
Ordliste over anvendte forkortelser \
Abstract/resumé \
Hypotese/projektets formål \
Indledning \
Metoder og materialer \
Resultater \
Diskussion \
Konklusion \
Perspektivering \
Referencer/litteraturliste \
Bilag

#outline(title: [Contents], depth: 3)
#pagebreak()
#outline(title: [List of figures], target: figure)
#pagebreak()
#outline(title: [List of tables], target: figure.where(kind: table))
#pagebreak()

#set page(numbering: "1")
#counter(page).update(1)

#include "kapitler/01_indledning.typ"
#include "kapitler/03_teori.typ"
#include "kapitler/04_metode_1.typ"
#include "kapitler/05_metode_2.typ"
#include "kapitler/06_analalogier.typ"
#include "kapitler/07_konklusion.typ"

#pagebreak()
= References
#bibliography("references.bib", style: "ieee")

#pagebreak()
#set heading(numbering: "A.1")
#include "bilag/bilagA.typ"
#include "bilag/bilagB.typ"
