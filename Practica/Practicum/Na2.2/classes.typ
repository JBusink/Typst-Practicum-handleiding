#import "../../styl.typ": *
#show: stijl.with(titel: "Classes en methoden", kop: "Technische Natuurkunde — Na2.2")

#praktikumtitle[Classes en methoden in Python]

In deze opdracht schrijf je een Python-bestand waarin je vectoren maakt, ze schaalt en de hoek tussen twee vectoren berekent. Werk op de computer in Thonny. Bewaar je bestand als `oefening_classes.py`. Zet je testaanroepen onder de definitie van de class, zonder inspringing.

Met `class` definieer je een eigen type. Een vector in het vlak heeft twee componenten, $x$ en $y$. De class `vector` bewaart die componenten en heeft een *methode* om de lengte van de vector te berekenen. Een methode is een functie die binnen de class is gedefinieerd.

#jupytercode([oefening_classes.py — Een vector definiëren])[
  ```python
  from math import sqrt

  class vector:
      def __init__(self, x, y):
          self.x = x
          self.y = y

      def lengte(self):
          return sqrt(self.x ** 2 + self.y ** 2)
  ```
]

*Een object aanmaken.* Met `v = vector(3, 4)` maak je een vector. Python roept automatisch `__init__` aan met het nieuwe object als `self`, met 3 als `x` en met 4 als `y`. De regel `self.x = x` bewaart de eerste component in het object. Zo’n opgeslagen waarde heet een *attribuut*. Na het aanmaken kun je beide componenten opvragen als `v.x` en `v.y`.

*Een methode aanroepen.* Bij `v.lengte()` geeft Python het object vóór de punt door als `self`. Daarom blijven de haakjes bij deze aanroep leeg. De methode gebruikt de componenten van `v` en geeft met `return` de lengte terug. Bij een tweede vector verwijst `self` naar dat tweede object.

#opdracht(title: [Opdracht 1 — Maak twee vectoren])[
  + Zet de voorbeeldcode voor de class `vector` in `oefening_classes.py`. Zet daaronder, zonder inspringing, op twee aparte regels `v = vector(3, 4)` en `w = vector(0, 2)`.
  + Bereken op papier de lengte van elke vector. Voeg `print(v.lengte(), w.lengte())` toe en voer je bestand uit met F5. Vergelijk je berekening met de uitvoer: `5.0 2.0`.
  + Voeg onder de printregel `v.x = 0` toe en print beide lengtes opnieuw. Je ziet nu `4.0 2.0`. Schrijf als commentaar bij deze regel op naar welk object `self` verwijst bij `v.lengte()` en waarom de lengte van `w` gelijk blijft.
]

#opdracht(title: [Opdracht 2 — Schaal een vector])[
  + Zoek in de class de regel `def lengte(self):`. Begin onder die methode een nieuwe methode met `def schaal(self, factor):`, even ver ingesprongen als `def lengte`. Schrijf in de nieuwe methode twee regels: vermenigvuldig eerst `self.x` met `factor` en bewaar de uitkomst in `self.x`. Doe daarna hetzelfde voor `self.y`.
  + Maak onderaan je bestand een verse vector met `v = vector(3, 4)`. Roep op de volgende regel `v.schaal(2)` aan. Toon met `print(v.x, v.y, v.lengte())` wat er in het object is veranderd. Controleer of je `6 8 10.0` krijgt.
  + Roep op dezelfde vector `v.schaal(0.5)` aan. Voorspel de drie waarden voordat je ze opnieuw print. Noteer bij deze aanroep als commentaar welk object `self` is en welke waarde `factor` heeft.
]

#opdracht(title: [Opdracht 3 — Bepaal de hoek tussen twee vectoren])[
  Leg de beginpunten van twee vectoren $v$ en $w$ op elkaar. De hoek $theta$ tussen de vectoren is de kleinste draaihoek van de ene richting naar de andere en ligt tussen 0° en 180°. Voor twee vectoren met een lengte groter dan nul volgt deze hoek uit het inproduct:
  $ cos(theta) = (v dot w) / (norm(v) norm(w)) = (v_x w_x + v_y w_y) / (norm(v) norm(w)). $

  + Voeg bovenaan je bestand `acos` en `degrees` toe aan de import uit `math`. Schrijf in de class de methodekop `def hoek(self, andere):`. Bij de aanroep `v.hoek(w)` is `self` de vector `v` en is `andere` de vector `w`.
  + Bereken in de methode eerst beide lengtes met `self.lengte()` en `andere.lengte()`. Is een van beide nul, stop dan met `raise ValueError("Een nulvector heeft geen richting")`.
  + Bereken de teller uit de formule: vermenigvuldig de twee x-componenten, vermenigvuldig de twee y-componenten en tel de producten op. Deel de teller door het product van de lengtes. Bewaar de uitkomst als `cosinus`.
  + Begrens `cosinus` met `max(-1, min(1, cosinus))` om afrondingsfouten op te vangen. Gebruik de begrensde waarde in `acos`, zet de uitkomst met `degrees` om naar graden en geef het resultaat terug met `return`.
  + Test onder de class met `v = vector(1, 0)` en `w = vector(1, 1)`. Print `round(v.hoek(w), 1)`: je verwacht `45.0`. Herhaal met `w = vector(0, 2)` en `w = vector(-1, 0)`. Controleer of je respectievelijk `90.0` en `180.0` krijgt. Probeer als laatste `v.hoek(vector(0, 0))` en controleer de foutmelding.
]
