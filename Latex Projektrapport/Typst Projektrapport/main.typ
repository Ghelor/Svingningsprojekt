#set document(
  title: "Free and Driven Harmonic Oscillations",
  author: "Holger, Sebastian, Liv, Casper, Nicole",
)

#let navy = rgb("#1c354e")
#let blue = rgb("#00468c")
#let report-header = align(left)[#text(size: 8pt, fill: navy)[*Svingningsprojekt*]]
#let report-footer = context align(center)[#text(size: 9pt, fill: navy)[#counter(page).display()]]

#set page(
  paper: "a4",
  margin: (top: 2.7cm, bottom: 2.7cm, left: 3cm, right: 3cm),
  header: report-header,
  footer: report-footer,
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.6em, spacing: 0.45em, justify: true)
#set heading(numbering: "1.1")
#set math.equation(numbering: "(1)")
#show link: set text(fill: blue)
#show heading.where(level: 1): set text(fill: navy, weight: "bold", size: 20pt)
#show heading.where(level: 2): set text(fill: navy, weight: "bold", size: 14pt)
#show heading.where(level: 3): set text(fill: navy, weight: "bold", size: 11pt)
#show raw: set text(size: 7pt)

#include "frontmatter/forside.typ"
#pagebreak()

#set page(numbering: "i", header: report-header, footer: report-footer)
#outline(title: [Contents], depth: 3)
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
#set heading(numbering: none)
#bibliography("references.bib", title: [References], style: "ieee")

#pagebreak()
#outline(title: [List of figures], target: figure.where(kind: image))
#pagebreak()
#outline(title: [List of tables], target: figure.where(kind: table))

#pagebreak()
#include "bilag/bilagA.typ"
