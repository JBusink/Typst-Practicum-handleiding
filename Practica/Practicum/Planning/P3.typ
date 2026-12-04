#import "../../styl.typ": *
#show: stijl.with(titel: "P3", kop: "Technische Natuurkunde — Planning")

#page(flipped: true, margin: 1.5cm, header: none, footer: none)[
  #set text(size: 9pt)

  #heading(level: 1, numbering: none)[
    Planning Periode 3 (2026–2027)
  ]

  #figure(
    [
      #table(
        columns: (1.5fr, 1.5fr, 2fr, 2fr, 4fr, 4fr),
        align: (center, center, center, center, left, left),

        // Kolomkoppen
        table.header(
          table.cell(x: 0, y: 0)[#strong[Kalenderweek]],
          table.cell(x: 1, y: 0)[#strong[Periodeweek]],
          table.cell(x: 2, y: 0)[#strong[Ma 12:00–14:30]],
          table.cell(x: 3, y: 0)[#strong[Ma 14:30–17:00]],
          table.cell(x: 4, y: 0)[#strong[Activiteit Bijeenkomst 1]],
          table.cell(x: 5, y: 0)[#strong[Activiteit Bijeenkomst 2]],
        ),

        // Blok 3
        table.cell(
          x: 0, y: 1, colspan: 6,
          align: center, fill: rgb("E6E6E6")
        )[#strong[Blok 3]],

        // Periodeweek 1
        table.cell(x: 0, y: 2)[5],
        table.cell(x: 1, y: 2)[1],
        table.cell(x: 2, y: 2)[1-feb],
        table.cell(x: 3, y: 2)[1-feb],
        table.cell(x: 4, y: 2)[Gr. 1: SEM-EDX woensdag 3 feb],
        table.cell(x: 5, y: 2)[Gr. 2: SEM-EDX woensdag 3 feb],

        // Periodeweek 2
        table.cell(x: 0, y: 3)[6],
        table.cell(x: 1, y: 3)[2],
        table.cell(x: 2, y: 3)[8-feb],
        table.cell(x: 3, y: 3)[8-feb],
        table.cell(x: 4, y: 3)[Gr. 1: SEM-EDX woensdag 10 feb],
        table.cell(x: 5, y: 3)[Gr. 2: SEM-EDX woensdag 10 feb],

        // Periodeweek 3
        table.cell(x: 0, y: 4)[7],
        table.cell(x: 1, y: 4)[3],
        table.cell(x: 2, y: 4)[15-feb],
        table.cell(x: 3, y: 4)[15-feb],
        table.cell(x: 4, y: 4)[
          Gr. 1: $e \/ m_e$-bepalen & elektronendiffractie
        ],
        table.cell(x: 5, y: 4)[
          Gr. 2: $e \/ m_e$-bepalen & elektronendiffractie
        ],

        // Periodeweek 4 – Voorjaarsvakantie
        table.cell(x: 0, y: 5, fill: rgb("FFCCCC"))[8],
        table.cell(x: 1, y: 5, fill: rgb("FFCCCC"))[4],
        table.cell(
          x: 2, y: 5, colspan: 4,
          align: center, fill: rgb("FFCCCC")
        )[#strong[Voorjaarsvakantie (22–28 februari)]],

        // Periodeweek 5
        table.cell(x: 0, y: 6)[9],
        table.cell(x: 1, y: 6)[5],
        table.cell(x: 2, y: 6)[1-mrt],
        table.cell(x: 3, y: 6)[1-mrt],
        table.cell(x: 4, y: 6)[
          Gr. 1: Elektronendiffractie & $e \/ m_e$-bepalen
        ],
        table.cell(x: 5, y: 6)[
          Gr. 2: Elektronendiffractie & $e \/ m_e$-bepalen#super[1]
        ],

        // Periodeweek 6
        table.cell(x: 0, y: 7)[10],
        table.cell(x: 1, y: 7)[6],
        table.cell(x: 2, y: 7)[8-mrt],
        table.cell(x: 3, y: 7)[8-mrt],
        table.cell(
          x: 4, y: 7, colspan: 2, align: center
        )[Gr. 1: Apparaatcommunicatie],

        // Periodeweek 7
        table.cell(x: 0, y: 8)[11],
        table.cell(x: 1, y: 8)[7],
        table.cell(x: 2, y: 8)[15-mrt],
        table.cell(x: 3, y: 8)[15-mrt],
        table.cell(
          x: 4, y: 8, colspan: 2, align: center
        )[Gr. 2: Apparaatcommunicatie],

        // Periodeweek 8
        table.cell(x: 0, y: 9)[12],
        table.cell(x: 1, y: 9)[8],
        table.cell(x: 2, y: 9)[22-mrt],
        table.cell(x: 3, y: 9)[22-mrt],
        table.cell(
          x: 4, y: 9, colspan: 2, align: center
        )[Reserveweek / inhaalpracticum],

        // Periodeweek 9 – Tweede paasdag
        table.cell(x: 0, y: 10, fill: rgb("FFCCCC"))[13],
        table.cell(x: 1, y: 10, fill: rgb("FFCCCC"))[9],
        table.cell(
          x: 2, y: 10, colspan: 4,
          align: center, fill: rgb("FFCCCC")
        )[#strong[Tweede paasdag (29 maart) – geen practicum]],

        // Periodeweek 10
        table.cell(x: 0, y: 11)[14],
        table.cell(x: 1, y: 11)[10],
        table.cell(
          x: 2, y: 11, colspan: 4, align: center
        )[#strong[Geen practicum / tentamens]],
      )
    ],
    caption: [Planning practica blok 3, studiejaar 2026–2027.],
    kind: table,
  )

  #text(size: 8pt)[
    #super[1] Groepen alterneren: dezelfde opbouw,
    maar de groepen wisselen van experiment.
  ]
]