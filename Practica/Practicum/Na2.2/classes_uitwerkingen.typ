#import "../../styl.typ": *
#show: stijl.with(titel: "Classes — Uitwerkingen", kop: "Technische Natuurkunde — Na2.2")
#praktikumtitle[Classes en methoden — Uitwerkingen]

Elke uitwerking is een zelfstandig Python-programma. Voer de twee codeblokken per opdracht op volgorde uit in hetzelfde bestand.

#heading(level: 1, numbering: none)[Opdracht 1 — Maak twee vectoren]

De lengtes zijn $sqrt(3^2 + 4^2) = 5$ en $sqrt(0^2 + 2^2) = 2$.

#jupytercodesolutions([De class])[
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

#jupytercodesolutions([Testaanroepen])[
```python
v = vector(3, 4)
w = vector(0, 2)
print(v.lengte(), w.lengte())

v.x = 0  # Bij v.lengte() is self het object v. w heeft eigen componenten.
print(v.lengte(), w.lengte())
```
]

*Verwachte uitvoer*

```
5.0 2.0
4.0 2.0
```

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[Opdracht 2 — Schaal een vector]

Bij verdubbelen worden de componenten 6 en 8. Halveren brengt de vector terug naar (3, 4), met lengte 5.

#jupytercodesolutions([De class])[
```python
from math import sqrt

class vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def lengte(self):
        return sqrt(self.x ** 2 + self.y ** 2)

    def schaal(self, factor):
        self.x *= factor
        self.y *= factor
```
]

#jupytercodesolutions([Testaanroepen])[
```python
v = vector(3, 4)
v.schaal(2)
print(v.x, v.y, v.lengte())

v.schaal(0.5)  # self verwijst naar v en factor is 0.5.
print(v.x, v.y, v.lengte())
```
]

*Verwachte uitvoer*

```
6 8 10.0
3.0 4.0 5.0
```

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[Opdracht 3 — Bepaal de hoek tussen twee vectoren]

De methode deelt het inproduct door het product van de lengtes. Begrenzen houdt de cosinus ook bij afrondingsfouten binnen het bereik van `acos`.

#jupytercodesolutions([De class])[
```python
from math import acos, degrees, sqrt

class vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def lengte(self):
        return sqrt(self.x ** 2 + self.y ** 2)

    def schaal(self, factor):
        self.x *= factor
        self.y *= factor

    def hoek(self, andere):
        lengte_v = self.lengte()
        lengte_w = andere.lengte()
        if lengte_v == 0 or lengte_w == 0:
            raise ValueError("Een nulvector heeft geen richting")

        inproduct = self.x * andere.x + self.y * andere.y
        cosinus = inproduct / (lengte_v * lengte_w)
        cosinus = max(-1, min(1, cosinus))
        return degrees(acos(cosinus))
```
]

#jupytercodesolutions([Testaanroepen])[
```python
v = vector(1, 0)
for w in (vector(1, 1), vector(0, 2), vector(-1, 0)):
    print(round(v.hoek(w), 1))

try:
    v.hoek(vector(0, 0))
except ValueError as fout:
    print(fout)
```
]

*Verwachte uitvoer*

```
45.0
90.0
180.0
Een nulvector heeft geen richting
```
