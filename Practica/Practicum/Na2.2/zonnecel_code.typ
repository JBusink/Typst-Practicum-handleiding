// De handleiding en de uitwerkingen gebruiken dezelfde MicroPython-code.
#let hoofdprogramma = read("Raspberry Pi/main.py").replace("\r\n", "\n").trim()
#let delen = hoofdprogramma.split("# %% Meetreeks\n")
#assert(delen.len() == 2, message: "Controleer de markering voor de meetreeks in main.py.")
#let initialisatie = delen.first().trim()
#let meetlus = delen.last().trim()

#let werkpunt = ```python
DAC_waarde = 0
try:
    U_dac, U, I, P = cel.meet_werkpunt(DAC_waarde)
    print("Klemspanning (V):", U)
    print("Stroom (mA):", I)
finally:
    cel.reset()
```
