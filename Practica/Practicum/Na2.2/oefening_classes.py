# %% Maak twee vectoren
from math import sqrt


class vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def lengte(self):
        return sqrt(self.x ** 2 + self.y ** 2)


v = vector(3, 4)
w = vector(0, 2)
print(v.lengte(), w.lengte())

# Bij v.lengte() is self de vector v.
# De vector w heeft eigen componenten en verandert dus niet.
v.x = 0
print(v.lengte(), w.lengte())


# %% Schaal een vector
from math import sqrt


class vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def lengte(self):
        return sqrt(self.x ** 2 + self.y ** 2)

    def schaal(self, factor):
        self.x = self.x * factor
        self.y = self.y * factor


v = vector(3, 4)
v.schaal(2)
print(v.x, v.y, v.lengte())

v.schaal(0.5)  # self is hier dezelfde vector v en factor is 0.5.
print(v.x, v.y, v.lengte())


# %% Bepaal de hoek tussen twee vectoren
from math import sqrt
from numpy import acos, degrees


class vector:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def lengte(self):
        return sqrt(self.x ** 2 + self.y ** 2)

    def schaal(self, factor):
        self.x = self.x * factor
        self.y = self.y * factor

    def hoek(self, andere):
        lengte_v = self.lengte()
        lengte_w = andere.lengte()
        if lengte_v == 0 or lengte_w == 0:
            raise ValueError("Een nulvector heeft geen richting")

        inproduct = self.x * andere.x + self.y * andere.y
        cosinus = inproduct / (lengte_v * lengte_w)
        cosinus = max(-1, min(1, cosinus))
        return degrees(acos(cosinus))


v = vector(1, 0)
for w in (vector(1, 1), vector(0, 2), vector(-1, 0)):
    print(round(v.hoek(w), 1))

try:
    v.hoek(vector(0, 0))
except ValueError as fout:
    print(fout)
