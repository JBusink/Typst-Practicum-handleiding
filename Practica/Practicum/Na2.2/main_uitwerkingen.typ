#import "../../Template_wis.typ": documentstijl, notebookcel
#import "../../styl.typ": opdracht
#import "zonnecel_code.typ": initialisatie, werkpunt, meetlus

#show: documentstijl.with(
  titel: "Zonnecel — Uitwerkingen van main.py",
  vak: "Technische Natuurkunde — Na2.2",
)

// Elk blok bevat een volledig programma voor de Pico.
#let voorbeeld(nr, titel, uitleg, programma, uitvoer) = {
  if nr > 1 { pagebreak(weak: true) }
  opdracht(uitleg, title: titel)
  notebookcel(nr, [main.py], [
    #set par(leading: if nr == 3 { 0.25em } else { 0.32em }, justify: false)
    #show raw: set text(size: if nr == 3 { 9pt } else { 9.5pt })
    #raw(programma, lang: "python", block: true)
  ], uitvoer)
}

Elke pagina bevat één versie van `main.py` met voorbeelduitvoer voor de Shell in Thonny.

#voorbeeld(1, [Opdracht 1 — Controleer de adressen en meet één werkpunt], [
  Start in Thonny de scanner op de Pico met de groene uitvoerknop. Neem de GPIO-nummers en beide adressen over. Voer voor stap 1.3 alleen de code tot en met de melding over DAC-code 0 uit. Controleer die melding en beide adressen in de Shell.

  Volg stap 1.4 van de handleiding voor het aansluiten van de cel. Voeg voor stap 1.5 de rest van het blok toe. Na de meting zet `finally` de DAC terug op nul.
], initialisatie + "\n\n" + werkpunt.text, [
  ```
  Gevonden I2C-adressen: ['0x40', '0x60']
  Initialisatie voltooid. DAC-code: 0
  Klemspanning (V): 0.55
  Stroom (mA): 0.0
  ```
])

#voorbeeld(2, [Opdracht 2 — Doorloop de meetreeks], [
  Gebruik de instellingen van je eigen print. Kies de bovengrens en stapgrootte volgens het vrijgegeven meetbereik. Bij een volledig bereik levert `range(0, 4096, 4)` precies 1024 codes van 0 tot en met 4092. Python slaat de bovengrens 4096 over.

  Klik in Thonny op de groene uitvoerknop. Elke regel na de initialisatie bevat de DAC-code, de klemspanning in V en de stroom in mA. Hieronder staan de eerste drie meetpunten.
], initialisatie + "\n\n" + meetlus, [
  ```
  Gevonden I2C-adressen: ['0x40', '0x60']
  Initialisatie voltooid. DAC-code: 0
  0 0.55 0.0
  4 0.55 0.0
  8 0.55 0.0
  ```
])

#let opslag = ```python
BESTANDSNAAM = "zonnecel_01.csv"
if BESTANDSNAAM in os.listdir():
    raise ValueError("Kies een nieuwe bestandsnaam voor deze meting.")

logger = DataLogger(BESTANDSNAAM, ["DAC", "U_DAC_V", "U_V", "I_mA", "P_W"])
logger.start()
DAC_STAP = 4
try:
    for waarde in range(0, 4096, DAC_STAP):
        U_dac, U, I, P = cel.meet_werkpunt(waarde)
        print(waarde, U, I)
        logger.log(waarde, U_dac, U, I, P / 1000)
finally:
    try:
        cel.reset()
    finally:
        logger.stop()
print("Opgeslagen:", BESTANDSNAAM)
```

#voorbeeld(3, [Opdracht 2 — Bewaar de meetreeks als CSV], [
  Gebruik je eigen instellingen, het vrijgegeven bereik en een nieuwe bestandsnaam. De logger voegt de tijd toe. Deel $U I$ in mW door 1000 voor `P_W`. Download de CSV na afloop via Beeld → Bestanden. De Shell-uitvoer is ingekort.
], "import os\nfrom datalogger import DataLogger\n" + initialisatie + "\n\n" + opslag.text, [
  ```
  Gevonden I2C-adressen: ['0x40', '0x60']
  Initialisatie voltooid. DAC-code: 0
  0 0.55 0.0
  ...
  Opgeslagen: zonnecel_01.csv
  ```
])
