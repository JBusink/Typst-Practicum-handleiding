#import "../../../Template Professional Development/template.typ": professional-development
#show: professional-development.with(
  titel: "Rubriek Presentatie 1",
  subtitel: "Week 5 · context, doel en meetopstelling · ongeveer 8 minuten",
  documenttype: "Beoordelingsformulier", liggend: true,
  tekstgrootte: 9pt, toon-header: false, titelruimte: 1mm,
)
// Gedeelde inhoudsbron: 15 subcriteria, maximaal 30 punten.
#let onderdelen = json("deelcriteria.json")
// Python vervangt de plaatsmarkeringen door interactieve PDF-velden.
#let veld(naam, breedte: 100%, hoogte: 7mm, soort: "text") = link(
  "https://form.invalid/" + soort + "/" + naam,
  box(width: breedte, height: hoogte, stroke: 0.5pt + black),
)
#let invoer(titel, naam, hoogte: 7mm, soort: "text") = [
  #text(weight: "bold", titel)
  #v(1mm)
  #veld(naam, hoogte: hoogte, soort: soort)
]
#let niveau(body, nummer, keuze) = grid(
  columns: (14pt, 1fr), column-gutter: 6pt, align: left + top,
  veld("criterium_" + str(nummer) + "/" + keuze, breedte: 14pt, hoogte: 14pt, soort: "radio"), body,
)
#let onderdeel(index) = {
  let groep = onderdelen.at(index)
  let start = onderdelen.slice(0, index).map(g => g.criteria.len()).sum(default: 0)
  let rijen = (table.cell(colspan: 5, inset: (x: 6pt, y: 4pt))[
    *#groep.titel* #h(1fr) *Score:* #veld("score_" + str(index + 1), breedte: 18mm, hoogte: 5mm)
  ],)
  for (j, rij) in groep.criteria.enumerate() {
    rijen += ([*#rij.at(0)*],
      niveau(rij.at(1), start + j + 1, "Uitstekend"),
      niveau(rij.at(2), start + j + 1, "Voldoende"),
      niveau(rij.at(3), start + j + 1, "Onvoldoende"), veld("na_" + str(start + j + 1), breedte: 14pt, hoogte: 14pt, soort: "check"))
  }
  rijen
}
#let beoordeling(indices) = table(
  columns: (18%, 26%, 26%, 25%, 5%),
  inset: (x: 6pt, y: 3pt), stroke: (x: none, y: 0.3pt + black),
  table.hline(y: 0, stroke: 0.8pt + black),
  table.header([*Subcriterium*], [*Uitstekend (2 punten)*], [*Voldoende (1 punt)*], [*Onvoldoende (0 punten)*], [*N/A*]),
  table.hline(y: 1, stroke: 0.5pt + black),
  ..indices.map(onderdeel).flatten(),
  table.hline(stroke: 0.8pt + black),
)
#grid(columns: (1.5fr, 1fr, 1fr), gutter: 3mm,
  invoer("Student / studentnummer:", "student"),
  invoer("Beoordelaar:", "beoordelaar"),
  invoer("Datum / stageproject:", "datum_stageproject"),
)
#v(2mm)
#beoordeling((0, 1))
#v(3mm)
#grid(columns: (1.6fr, 1fr), gutter: 3mm,
  invoer("Gestelde kritische vraag en kern van het antwoord:", "kritische_vraag_en_antwoord", hoogte: 20mm, soort: "multi"),
  invoer("Eindoordeel / vervolgafspraak:", "vervolgafspraak", hoogte: 20mm, soort: "multi"),
)
#pagebreak()
#text(size: 13pt, weight: "bold")[Rubriek Presentatie 1 — vervolg]
#v(2mm)
#beoordeling((2, 3, 4))
#v(2mm)
// Eindcijfer = totaal / toepasselijke punten * (10 - norm) + norm; automatisch in de invulbare PDF.
#grid(columns: (1fr, 1fr, 1fr), gutter: 3mm,
  [*Totaal punten:* #veld("totaal", breedte: 18mm, hoogte: 6mm) / #veld("maximum", breedte: 15mm, hoogte: 6mm)],
  [*Norm:* #veld("norm", breedte: 22mm, hoogte: 6mm)],
  [*Eindcijfer:* #veld("eindcijfer", breedte: 25mm, hoogte: 6mm)],
)
#v(2mm)
#grid(columns: (1fr, 1fr), gutter: 3mm,
  invoer("Sterke punten (met voorbeeld):", "sterke_punten", hoogte: 23mm, soort: "multi"),
  invoer("Belangrijkste verbeteractie:", "verbeteractie", hoogte: 23mm, soort: "multi"),
)

