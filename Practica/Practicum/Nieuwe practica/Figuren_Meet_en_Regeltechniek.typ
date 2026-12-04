#import "@preview/cetz:0.5.2": canvas, draw

#let label(p, body) = draw.content(p, text(size: 8pt, body))
#let lijn(..points) = draw.line(..points)
#let pijl(..points) = draw.line(..points, mark: (end: ">"))
#let blok(a, b, p, body) = {
  draw.rect(a, b)
  label(p, body)
}
#let knoop(p) = draw.circle(p, radius: 0.04, fill: black)

#let hydrauliek() = canvas(length: 9mm, {
  blok((0, 0), (3.2, 2.8), (1.6, 0.4), [Voorraadbak])
  blok((8.4, 0), (12, 3.7), (10.2, 0.36), [Werkreservoir])
  pijl((1.5, 2.8), (1.5, 4.25), (10.2, 4.25), (10.2, 3.7))
  label((5.8, 4.55), [Regelbare toevoer $q_"in"$])
  pijl((8.4, 3.3), (3.6, 3.3), (3.6, 2.5), (3.2, 2.5))
  label((5.8, 3.58), [Passieve overloop])
  for (y, naam) in ((1.83, [Pomp 2]), (0.94, [Pomp 1])) {
    pijl((4.65, y), (3.2, y))
    pijl((8.4, y), (7, y))
    blok((4.65, y - 0.26), (7, y + 0.26), (5.825, y), naam)
  }
  for (y, naam) in ((0.85, [$L_1$]), (1.5, [$H_1$]), (2.15, [$L_2$]), (2.8, [$H_2$])) {
    lijn((11.15, y), (12, y))
    label((10.85, y), naam)
  }
})

#let contact(x, y, naam) = {
  lijn((x - 0.18, y - 0.18), (x - 0.18, y + 0.18))
  lijn((x + 0.18, y - 0.18), (x + 0.18, y + 0.18))
  label((x, y + 0.38), naam)
}

#let relaistak(vrijgave, laag, hoog, geheugen, uitgang, plc: false) = {
  lijn((0, 2.3), (1 - 0.18, 2.3))
  contact(1, 2.3, vrijgave)
  lijn((1.18, 2.3), (2.82, 2.3))
  contact(3, 2.3, laag)
  lijn((3.18, 2.3), (5.82, 2.3))
  contact(6, 2.3, hoog)
  lijn((6.18, 2.3), (9.1, 2.3))
  lijn((4.5, 2.3), (4.5, 1.25), (5.82, 1.25))
  contact(6, 1.25, geheugen)
  lijn((6.18, 1.25), (7.5, 1.25), (7.5, 2.3))
  knoop((4.5, 2.3))
  knoop((7.5, 2.3))
  if plc {
    draw.arc((9.1, 2.3), start: 180deg, stop: 140deg, radius: 0.52)
    draw.arc((9.1, 2.3), start: 180deg, stop: 220deg, radius: 0.52)
    draw.arc((10.5, 2.3), start: 0deg, stop: 40deg, radius: 0.52)
    draw.arc((10.5, 2.3), start: 0deg, stop: -40deg, radius: 0.52)
    label((9.8, 2.68), uitgang)
  } else {
    blok((9.1, 2.07), (10.5, 2.53), (9.8, 2.3), uitgang)
  }
  lijn((10.5, 2.3), (11.5, 2.3))
}

#let relais() = canvas(length: 9mm, {
  relaistak([$E$], [$L_1$], [$H_1$], [K₁ NO], [K₁ spoel])
  label((0, 2.74), [+ stuur])
  label((11.5, 2.74), [0 V])
  lijn((0, 0), (1, 0))
  blok((1, -0.2), (2.7, 0.2), (1.85, 0), [Zekering])
  lijn((2.7, 0), (5.82, 0))
  contact(6, 0, [K₁ NO])
  lijn((6.18, 0), (9.1, 0))
  blok((9.1, -0.23), (10.5, 0.23), (9.8, 0), [Pomp 1])
  lijn((10.5, 0), (11.5, 0))
  label((0, 0.44), [+ pomp na stop])
  label((11.5, 0.44), [0 V])
})

#let ladder() = canvas(length: 9mm, {
  lijn((0, 0.9), (0, 3))
  lijn((11.5, 0.9), (11.5, 3))
  relaistak([$E$], [$L_i$], [$H_i$], [$d_i$], [$d_i$], plc: true)
})

#let toestand() = canvas(length: 9mm, {
  blok((0, 0), (2.25, 1.4), (1.125, 0.7), [Uit ($u_i=0$)])
  blok((9.15, 0), (11.4, 1.4), (10.275, 0.7), [Aan ($u_i=1$)])
  pijl((2.25, 1.1), (9.15, 1.1))
  label((5.7, 1.37), [$E and L_i and H_i$])
  pijl((9.15, 0.3), (2.25, 0.3))
  label((5.7, 0.01), [$not E or not L_i$])
})

#let niveau() = canvas(length: 9mm, {
  pijl((0, 0), (11.8, 0))
  pijl((0, 0), (0, 3.2))
  label((11.85, -0.27), [$t$ (s)])
  label((0, 3.47), [$h$ (m)])
  for (y, naam) in ((0.65, [$h_(1,L)$]), (1.5, [$h_(1,H)$ klein]), (2.35, [$h_(1,H)$ groot])) {
    draw.line((0, y), (11.3, y), stroke: (paint: gray, dash: "dotted"))
    draw.content((-0.12, y), text(size: 8pt, naam), anchor: "east")
  }
  draw.line((0, 0.65), (2, 1.5), (3.2, 0.65), (5.2, 1.5), (6.4, 0.65), (8.4, 1.5), (9.6, 0.65), (11.3, 1.3725), stroke: blue)
  draw.line((0, 0.65), (4, 2.35), (6.4, 0.65), (10.4, 2.35), (11.3, 1.7125), stroke: (paint: black, dash: "dashed"))
})

#let analoog() = canvas(length: 9mm, {
  lijn((0, 1.55), (1.15, 1.55))
  blok((1.15, 1.3), (2.55, 1.8), (1.85, 1.55), [$Z_"in"$])
  lijn((2.55, 1.55), (5.3, 1.55))
  lijn((3.8, 1.55), (3.8, 2.8), (5.7, 2.8))
  blok((5.7, 2.55), (7.1, 3.05), (6.4, 2.8), [$Z_"f"$])
  lijn((7.1, 2.8), (8.55, 2.8), (8.55, 1.1))
  lijn((5.3, 0), (5.3, 2.2), (7.6, 1.1), (5.3, 0))
  lijn((3.3, 0.65), (5.3, 0.65))
  lijn((7.6, 1.1), (10.1, 1.1))
  knoop((3.8, 1.55))
  knoop((8.55, 1.1))
  label((5.58, 1.55), [−])
  label((5.58, 0.65), [+])
  label((0.35, 1.83), [$v_"in"$])
  label((3.4, 0.36), [$V_"ref"$])
  label((9.7, 1.4), [$v_"o"$])
})

#let schmitt-schema() = canvas(length: 9mm, {
  lijn((0, 2.55), (5.3, 2.55))
  label((0.35, 2.83), [$v_"in"$])
  lijn((5.3, 1), (5.3, 3.2), (7.6, 2.1), (5.3, 1))
  label((5.58, 2.55), [−])
  label((5.58, 1.65), [+])
  lijn((0, 1.65), (1.15, 1.65))
  label((0.35, 1.93), [$v_"d"$])
  blok((1.15, 1.4), (2.55, 1.9), (1.85, 1.65), [$R_"b"$])
  lijn((2.55, 1.65), (5.3, 1.65))
  lijn((3.8, 1.65), (3.8, 0.4), (5.7, 0.4))
  blok((5.7, 0.15), (7.1, 0.65), (6.4, 0.4), [$R_"p"$])
  lijn((7.1, 0.4), (8.55, 0.4), (8.55, 2.1))
  lijn((7.6, 2.1), (10.1, 2.1))
  knoop((3.8, 1.65))
  knoop((8.55, 2.1))
  label((9.7, 2.4), [$v_"o"$])
})

#let functieblokken() = canvas(length: 9mm, {
  blok((3, 0), (6.3, 1.1), (4.65, 0.55), [NOT $E$ OR NOT $L_i$])
  blok((7.5, 0), (10.25, 2.3), (8.875, 1.15), [Resetdominant])
  label((7.8, 1.7), [S])
  label((7.8, 0.55), [R])
  pijl((6.3, 0.55), (7.5, 0.55))
  pijl((1.7, 1.7), (7.5, 1.7))
  label((1.35, 1.7), [$H_i$])
  pijl((1.7, 0.55), (3, 0.55))
  label((1.15, 0.55), [$E, L_i$])
  pijl((10.25, 1.15), (11.4, 1.15))
  label((11.75, 1.15), [$d_i$])
})

#let plc-toestand() = canvas(length: 9mm, {
  for (x, naam) in ((0, [00]), (4.6, [10]), (9.2, [11])) {
    blok((x, 0), (x + 2, 1.4), (x + 1, 0.7), naam)
  }
  pijl((2, 1.04), (4.6, 1.04))
  label((3.3, 1.34), [$H_1$ nat])
  pijl((4.6, 0.36), (2, 0.36))
  label((3.3, 0.06), [$L_1$ droog])
  pijl((6.6, 1.04), (9.2, 1.04))
  label((7.9, 1.34), [$H_2$ nat])
  pijl((9.2, 0.36), (6.6, 0.36))
  label((7.9, 0.06), [$L_2$ droog])
})

#let scan() = canvas(length: 9mm, {
  label((0.67, 2.7), [Ingang])
  label((0.67, 0.95), [Uitgang])
  for x in (2, 4, 6, 8, 10) {
    draw.line((x, 0.2), (x, 3.2), stroke: (paint: gray, dash: "dotted"))
    pijl((x, 3.56), (x, 3.22))
  }
  lijn((1.6, 2.15), (2.7, 2.15), (2.7, 2.85), (3.35, 2.85), (3.35, 2.15), (6.2, 2.15), (6.2, 2.85), (11.3, 2.85))
  lijn((1.6, 0.58), (8.65, 0.58), (8.65, 1.28), (11.3, 1.28))
  label((3, 3.42), [$T_s$])
  draw.line((8, 0.34), (8.65, 0.34), mark: (start: "<", end: ">"))
  label((8.84, 0.30), [$t_"u"$])
  pijl((1.6, 0), (11.55, 0))
  label((11.6, -0.26), [$t$])
})
