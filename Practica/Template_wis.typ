// Opgaven en uitwerkingen in de stijl van de practicumhandleiding.
#import "styl.typ" as practicum
#import "@preview/lilaq:0.6.0" as lq

#let documentstijl(
  body,
  titel: "Opgaven",
  vak: "Natuurkunde",
  auteur: "",
  datum: datetime.today(),
  toon-header: true,
  toon-footer: true,
  toon-paginanummer: true,
  studiejaar: "2026-2027",
  opleiding: "Technische Natuurkunde",
) = {
  let datum = if datum == "" { datetime.today() } else { datum }
  show: practicum.stijl.with(
    titel: titel,
    kop: vak,
    datum: if type(datum) == datetime { datum } else { datetime.today() },
    studiejaar: studiejaar,
    opleiding: opleiding,
  )
  set document(author: auteur) if auteur != ""

  // Behoud de opties voor een eigen datumtekst en een verborgen kop of voet.
  set page(header: none) if not toon-header
  set page(footer: none) if not toon-footer
  set page(footer: context {
    let tekst = if type(datum) == datetime { practicum.nederlandse-datum(datum) } else { datum }
    grid(
      columns: (1fr, auto, 1fr),
      align: (left, center, right),
      [],
      [#tekst — #studiejaar — #opleiding],
      if toon-paginanummer { counter(page).display("1") },
    )
  }) if toon-footer and (not toon-paginanummer or type(datum) != datetime)

  practicum.praktikumtitle(titel)
  body
}

#let opgave-teller = counter("opgave")

#let maak-opgaven(modus: "beide") = {
  assert(
    modus in ("opgaven", "beide", "uitwerkingen"),
    message: "Ongeldige modus.",
  )

  let kop(label, titel) = [
    #label #context opgave-teller.display()#if titel != none [ — #titel]
  ]

  let opgave(body, titel: none) = {
    opgave-teller.step()
    if modus != "uitwerkingen" {
      practicum.opdracht(body, title: kop("Opgave", titel))
    }
  }

  let uitwerking(body, titel: none) = {
    if modus == "uitwerkingen" {
      practicum.opdracht(body, title: kop("Uitwerking", titel))
    } else if modus == "beide" {
      practicum.methode(body, title: kop("Uitwerking", titel))
    }
  }

  (opgave, uitwerking)
}

#let codeblok = practicum.jupytercode

// De uitvoer van één notebookcel, met het celnummer in de linkermarge.
#let uitvoerblok(nummer, body) = block(
  width: 100%,
  breakable: false,
  above: 0.5em,
  below: 1.4em,
)[
  #set par(leading: 0.33em, justify: false)
  #grid(
    columns: (auto, 1fr),
    inset: (x: 0.8em, y: 0.6em),
    stroke: 0.6pt + rgb("#a5a5a5"),
    grid.cell(fill: rgb("#f5f5f5"))[
      #text(fill: rgb("#a23b1c"), weight: "bold", raw("Out[" + str(nummer) + "]:"))
    ],
    body,
  )
]

#let notebookcel(nummer, titel, code, uitvoer) = block(breakable: false)[
  #codeblok([#raw("In [" + str(nummer) + "]:") #h(0.5em) #titel], code)
  #uitvoerblok(nummer, uitvoer)
]

#let antwoord = practicum.eqbox

#let opmerking(body) = block(
  width: 100%,
  inset: (left: 10pt, y: 6pt),
  stroke: (left: 2pt + practicum.HvABlauw),
  body,
)

#let scheidingslijn() = {
  v(5pt)
  line(length: 100%, stroke: 0.4pt)
  v(5pt)
}

#let figuurstijl(body) = {
  // Algemene instellingen voor grafieken
  show: lq.set-diagram(
    width: 12cm,
    height: 6.5cm,

    // Lichtgrijs raster
    grid: (
      stroke: 0.35pt + rgb("#e2e2e2"),
    ),

    // Rustige achtergrond
    fill: white,

    // Assen
    xaxis: (
      stroke: 0.7pt + black,
      subticks: none,
    ),
    yaxis: (
      stroke: 0.7pt + black,
      subticks: none,
    ),

    // Kleuren voor meerdere datasets
    cycle: (
      rgb("#2463a6"),
      rgb("#d17a32"),
      rgb("#31816b"),
      rgb("#a04e79"),
      rgb("#777777"),
    ),

    margin: 3%,
  )

  // Lettertype en tekstgrootte
  show lq.selector(lq.diagram): set text(
    size: 9pt,
    fill: black,
  )

  // Kleinere getallen langs de assen
  show lq.selector(lq.tick-label): set text(
    size: 8pt,
  )

  // Compacte legenda
  show lq.selector(lq.legend): set text(
    size: 8.5pt,
  )

  // Kortere, subtiele ticks
  show: lq.set-tick(
    inset: 0pt,
    outset: 3pt,
  )

  body
}
