#import "../../Template_wis.typ": documentstijl, maak-opgaven, notebookcel

#let modus = sys.inputs.at("modus", default: "uitwerkingen")
#let (opgave, uitwerking) = maak-opgaven(modus: modus)
#show: documentstijl.with(
  titel: "Classes en methoden in Python" + if modus == "uitwerkingen" { " — Uitwerkingen" } else { "" },
  vak: "Technische Natuurkunde — Na2.2",
)

#if modus != "opgaven" [
  Voer `oefening_classes.py` uit in Thonny of kopieer per opdracht het volledige Python-blok naar een nieuw bestand. Voor opdracht 3 heb je NumPy nodig.
]

// Elk # %%-blok bevat een titel, de volledige class en de testaanroepen.
#let blokken = read("oefening_classes.py").replace("\r\n", "\n").split("# %% ").slice(1)

#let opdracht(nummer, vraag, uitleg, uitvoer) = {
  let regels = blokken.at(nummer - 1).trim().split("\n")
  let code = regels.slice(1).join("\n").replace("\n\n\n", "\n\n")
  let titel = regels.first()
  if nummer > 1 and modus != "opgaven" { pagebreak(weak: true) }
  opgave(vraag, titel: titel)
  uitwerking(uitleg, titel: titel)
  if modus != "opgaven" {
    notebookcel(nummer, [oefening_classes.py — #titel], [
      #set par(leading: 0.33em)
      #show raw: set text(size: if modus == "beide" { 9pt } else { 10pt })
      #raw(code, lang: "python", block: true)
    ], uitvoer)
  }
}

#opdracht(1)[
  Maak `v = vector(3, 4)` en `w = vector(0, 2)`. Bepaal beide lengtes vóór en na `v.x = 0`.
][
  De stelling van Pythagoras geeft de lengtes van de twee vectoren.
  $ norm(v) = sqrt(3^2 + 4^2) = 5 quad "en" quad norm(w) = sqrt(0^2 + 2^2) = 2. $

  Na `v.x = 0` wijst $v$ recht omhoog en is de lengte $sqrt(0^2 + 4^2) = 4$.
  Bij `w.lengte()` verwijst `self` naar `w`. De componenten van `w` zijn nog steeds 0 en 2.
][
  ```
  5.0 2.0
  4.0 2.0
  ```
]

#opdracht(2)[
  Schrijf de methode `schaal`. Schaal een nieuwe vector $(3, 4)$ eerst met 2 en daarna met 0,5.
][
  Begin met een nieuwe vector $(3, 4)$. De methode `schaal` slaat beide producten direct in de vector op. Bij de tweede aanroep werk je dus verder met $(6, 8)$.
  $ (3, 4) times 2 = (6, 8) quad "en" quad (6, 8) times 0.5 = (3, 4). $

  De lengte verdubbelt van 5 naar 10 en wordt daarna weer 5. Omdat `0.5` een kommagetal is, toont Python de componenten na het halveren als `3.0` en `4.0`.
][
  ```
  6 8 10.0
  3.0 4.0 5.0
  ```
]

#opdracht(3)[
  Bereken de hoek van $(1, 0)$ met $(1, 1)$, $(0, 2)$ en $(-1, 0)$. Test ook de nulvector.
][
  Bij `v.hoek(w)` is `self` de vector `v` en `andere` de vector `w`. Voor $(1, 0)$ en $(1, 1)$ geldt
  $ cos(theta) = (1 dot 1 + 0 dot 1) / (1 dot sqrt(2)) = 1 / sqrt(2), quad theta = 45 degree. $

  Begrens de cosinus tot $[-1, 1]$ om afrondingsfouten op te vangen. `acos` geeft radialen en `degrees` zet ze om naar graden. De andere vectoren staan loodrecht op $v$ (90°) of wijzen de andere kant op (180°). Bij een nulvector voorkomt `ValueError` een deling door nul.
][
  ```
  45.0
  90.0
  180.0
  Een nulvector heeft geen richting
  ```
]
