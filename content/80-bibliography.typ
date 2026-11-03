
#import "bibliography-style.typ": bib-description, bib-entry, bibliography

#bibliography[
  #heading(level: 1, numbering: none)[Литература] <back:bibliography>
  #heading(level: 2, numbering: none)[Другие источники, названные автором]
  <back:other-author-sources>
  #bib-entry[#bib-description("Keldysh1939", mention: false, full: true)]
  <bib:Keldysh1939>
  #bib-entry[#bib-description("Goluzin1966", mention: false, full: true)]
  <bib:Goluzin1966>
  #bib-entry[#bib-description("Jenkins1962", mention: false, full: true)]
  <bib:Jenkins1962>
  #bib-entry[#bib-description("Hayman1958", mention: false, full: true)]
  <bib:Hayman1958>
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
  #heading(level: 2, numbering: none)[Дополнительная литература]
  <back:editorial-sources>
  #bib-entry[#bib-description("deBranges1985", mention: false, full: true)]
  <bib:deBranges1985>
]
