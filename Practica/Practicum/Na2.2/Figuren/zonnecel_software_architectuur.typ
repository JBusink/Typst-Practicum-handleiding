#import "@preview/cetz:0.4.2"

#let software-diagram = cetz.canvas({
  import cetz.draw: *

  // ==========================================
  // Kleuren
  // ==========================================

  let grijs = rgb("#64748B")
  let blauw = rgb("#2563EB")
  let groen = rgb("#16A34A")

  // ==========================================
  // Generieke class-box
  // ==========================================

  let class-box(
    x,
    y,
    w,
    h,
    titel,
    methoden: (),
    kleur: grijs,
  ) = {
    rect(
      (x, y),
      (x + w, y + h),
      radius: 0.12,
      stroke: 0.8pt + kleur,
      fill: kleur.lighten(94%),
    )

    // Titel
    content(
      (x + w / 2, y + h - 0.35),
      text(
        size: 11pt,
        weight: "bold",
        titel,
      ),
    )

    // Scheidingslijn
    line(
      (x, y + h - 0.7),
      (x + w, y + h - 0.7),
      stroke: 0.5pt + kleur,
    )

    // Methoden
    for (i, methode) in methoden.enumerate() {
      content(
        (x + 0.22, y + h - 1.05 - i * 0.42),
        anchor: "west",
        text(size: 8pt, raw(methode)),
      )
    }
  }

  // ==========================================
  // Verbindingslijnen
  // ==========================================

  // main.py -> Zonnecel en DataLogger

  line(
    (6, 8.5),
    (6, 8),
    stroke: 0.8pt,
  )

  line(
    (3.5, 7.5),
    (3.5, 8),
    (9.5, 8),
    (9.5, 7.5),
    stroke: 0.8pt,
  )

  // Zonnecel -> MCP4725 en INA226

  line(
    (3.5, 4.7),
    (3.5, 4.1),
    stroke: 0.8pt,
  )

  line(
    (1.65, 3.5),
    (1.65, 4.1),
    (5.35, 4.1),
    (5.35, 3.5),
    stroke: 0.8pt,
  )

  // DataLogger -> CSV-bestand

  line(
    (9.5, 4.7),
    (9.5, 3.5),
    stroke: 0.8pt,
  )

  // ==========================================
  // Hoofdprogramma
  // ==========================================

  rect(
    (3.75, 8.5),
    (8.25, 10),
    radius: 0.12,
    stroke: 0.8pt + grijs,
    fill: grijs.lighten(94%),
  )

  content(
    (6, 9.5),
    text(size: 12pt, weight: "bold")[main.py],
  )

  content(
    (6, 8.95),
    text(size: 9pt)[Meetexperiment],
  )

  // ==========================================
  // Zonnecel
  // ==========================================

  class-box(
    0.7,
    4.7,
    5.6,
    2.8,
    "Zonnecel",
    kleur: blauw,
    methoden: (
      "meet()",
      "stel_belasting_in()",
      "meet_werkpunt()",
      "reset()",
    ),
  )

  // ==========================================
  // DataLogger
  // ==========================================

  class-box(
    7.5,
    4.7,
    4,
    2.8,
    "DataLogger",
    kleur: groen,
    methoden: (
      "start()",
      "log()",
      "stop()",
    ),
  )

  // ==========================================
  // MCP4725
  // ==========================================

  class-box(
    0,
    1.3,
    3.3,
    2.2,
    "MCP4725",
    kleur: blauw,
    methoden: (
      "set_dac()",
      "set_voltage()",
      "reset()",
    ),
  )

  // ==========================================
  // INA226
  // ==========================================

  class-box(
    3.7,
    1.3,
    3.3,
    2.2,
    "INA226",
    kleur: blauw,
    methoden: (
      "meet_spanning()",
      "meet_stroom()",
      "meet()",
    ),
  )

  // ==========================================
  // CSV-bestand
  // ==========================================

  rect(
    (7.5, 1.3),
    (11.5, 3.5),
    radius: 0.12,
    fill: groen.lighten(97%),
    stroke: (
      paint: groen,
      thickness: 0.8pt,
      // dash: "dashed",
    ),
  )

  content(
    (9.5, 3.1),
    text(size: 11pt, weight: "bold")[Data opslag],
  )

  content(
    (9.5, 2.5),
    text(size: 9pt)[Instellingen],
  )
  content(
    (9.5, 2),
    text(size: 9pt)[Meting 1, Meting 2, ...],
  )
})

#figure(
  software-diagram,
  caption: [
    Overzicht van de modulaire softwarearchitectuur
    van de zonnecelopstelling.
  ],
) <fig:software-architectuur>
