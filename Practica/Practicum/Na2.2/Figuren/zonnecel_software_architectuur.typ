#import "@preview/cetz:0.4.2"

#let software-diagram = cetz.canvas({
  import cetz.draw: *

  // ==========================================
  // Kleuren
  // ==========================================

  let grijs = rgb("#64748B")
  let blauw = rgb("#2563EB")
  let groen = rgb("#16A34A")
  let oranje = rgb("#B45309")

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
    (6, 8.3),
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
  // De student voert de scanner apart uit en neemt de instellingen over.
  // ==========================================

  let programma(y, naam, taak, kleur) = {
    rect(
      (2.4, y),
      (9.6, y + 1.4),
      radius: 0.12,
      stroke: 0.8pt + kleur,
      fill: kleur.lighten(94%),
    )
    content((6, y + 0.94), text(size: 12pt, weight: "bold", naam))
    content((6, y + 0.4), text(size: 9pt, taak))
  }

  programma(10.55, "i2c_scanner.py", [I²C-scan vooraf in Thonny (bijlage F)], oranje)
  line(
    (6, 10.55),
    (6, 9.7),
    stroke: 0.9pt + oranje,
    mark: (end: ">", fill: oranje),
  )
  content(
    (6.25, 10.125),
    anchor: "west",
    text(size: 8.5pt, fill: oranje)[Neem SDA, SCL en beide adressen over],
  )
  programma(8.3, "main.py", [Controleert beide adressen met `i2c.scan()`], grijs)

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
    text(size: 11pt, weight: "bold")[Dataopslag],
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
    Software van de zonnecelopstelling. De meting start pas als beide modules reageren.
  ],
) <fig:software-architectuur>
