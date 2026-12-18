#import "../../styl.typ": *
#show: stijl.with(
  titel: "P3",
  kop: "Technische Natuurkunde — Planning"
)

#page(flipped: true, margin: 1.5cm, header: none, footer: none)[
  #set text(size: 9pt)

  #heading(level: 1, numbering: none)[
    Planning Periode 3 (2026–2027)
  ]

  #figure(
    [
      #table(
        columns: (1.5fr, 1.5fr, 1.5fr, 4fr, 4fr),
        align: (center, center, center, left, left),
        inset: 8pt,

        // Kolomkoppen
        table.header(
          [#strong[Kalenderweek]],
          [#strong[Periodeweek]],
          [#strong[Datum]],
          [#strong[Groep 1] \ Ma 12:00–14:30],
          [#strong[Groep 2] \ Ma 14:30–17:00],
        ),

        // Blok 3
        table.cell(
          colspan: 5,
          align: center,
          fill: rgb("E6E6E6")
        )[#strong[Blok 3]],

        // Periodeweek 1
        [5], [1], [1-feb],
        [SEM-EDX],
        [SEM-EDX],

        // Periodeweek 2
        [6], [2], [8-feb],
        [SEM-EDX],
        [SEM-EDX],

        // Periodeweek 3
        [7], [3], [15-feb],
        [$e \/ m_e$-bepalen],
        [Elektronendiffractie],

        // Periodeweek 4 – Voorjaarsvakantie
        table.cell(fill: rgb("FFCCCC"))[8],
        table.cell(fill: rgb("FFCCCC"))[4],
        table.cell(fill: rgb("FFCCCC"))[22-feb],
        table.cell(
          colspan: 2,
          align: center,
          fill: rgb("FFCCCC")
        )[#strong[Voorjaarsvakantie (22–28 februari)]],

        // Periodeweek 5
        [9], [5], [1-mrt],
        [Elektronendiffractie],
        [$e \/ m_e$-bepalen],

        // Periodeweek 6
        [10], [6], [8-mrt],
        [Apparaatcommunicatie],
        [Apparaatcommunicatie],

        // Periodeweek 7
        [11], [7], [15-mrt],
        [Apparaatcommunicatie],
        [Apparaatcommunicatie],

        // Periodeweek 8
        [12], [8], [22-mrt],
        table.cell(
          colspan: 2,
          align: center
        )[Reserveweek / inhaalpracticum],

        // Periodeweek 9 – Tweede paasdag
        table.cell(fill: rgb("FFCCCC"))[13],
        table.cell(fill: rgb("FFCCCC"))[9],
        table.cell(fill: rgb("FFCCCC"))[29-mrt],
        table.cell(
          colspan: 2,
          align: center,
          fill: rgb("FFCCCC")
        )[#strong[Tweede paasdag – geen practicum]],

        // Periodeweek 10
        [14], [10], [5-apr],
        table.cell(
          colspan: 2,
          align: center
        )[Geen practicum / tentamens],
      )
    ],
    caption: [Planning practica blok 3, studiejaar 2026–2027.],
    kind: table,
  )
]