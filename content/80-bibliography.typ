
#import "bibliography-style.typ": bib-description, bib-entry, bibliography

#bibliography[
  #heading(level: 1, numbering: none)[Литература] <back:bibliography>
  #heading(level: 2, numbering: none)[Другие источники, названные автором]
  <back:other-author-sources>
  #bib-entry[#bib-description("Menchoff1936", mention: false, full: true)]
  <bib:Menchoff1936>
  #bib-entry[#bib-description("Fikhtengolts1966c", mention: false, full: true)]
  <bib:Fikhtengolts1966c>
  #bib-entry[#bib-description(
    "Markushevich1945Basis",
    mention: false,
    full: true,
  )]
  <bib:Markushevich1945Basis>
]
