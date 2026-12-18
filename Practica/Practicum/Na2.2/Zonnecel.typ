#import "../../styl.typ": *
#show: stijl.with(titel: "Zonnecel", kop: "Technische Natuurkunde — Na2.2")

#praktikumtitle[Efficiëntie en vermogen van zonnecellen]

#heading(level: 1, numbering: none)[Leerdoelen]

#[
  #set list(marker: leerdoel-teken)
  - De student is bekend met het gebruik van Classes en Methods in Python.

  - De student kan de stroom-voltage karakteristiek (I-V curve) van zonnecellen uitleggen en experimenteel bepalen.

  - De student kan in Thonny een meetreeks programmeren en uitvoeren met een Raspberry Pi Pico.

  - De student kan, aan de hand van een zonnecel, een eenvoudig experiment opzetten, uitvoeren en analyseren, en de resultaten in een labjournaal rapporteren.
]

#v(1fr)

#veiligheid(title: [Veiligheid])[
  + Schakel de voeding uit voordat je aansluitingen verandert. Controleer de polariteit van de zonnecel en gebruik alleen de door de begeleider vrijgegeven instellingen van de PCB.

  + De lamp, MOSFET en shunt kunnen warm worden. Houd de lampopstelling vrij en raak warme onderdelen niet aan. Stop de meting bij overschrijding van de afgesproken stroom-, spannings- of vermogensgrenzen.

]

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[Introductie]

Zonnecellen vormen een belangrijk toepassingsgebied binnen de technische natuurkunde, waarin halfgeleiderfysica, optica en elektrische netwerkanalyse samenkomen. Een zonnecel, of fotovoltaïsche (PV) cel, zet invallend licht direct om in elektrische energie door middel van het fotovoltaïsche effect. Hierbij komen elektronen vrij wanneer fotonen met voldoende energie het halfgeleidermateriaal raken, meestal silicium. De vrijgekomen ladingsdragers worden vervolgens gescheiden door een intern elektrisch veld, waardoor een meetbare stroom ontstaat.

// #figure(
//   [
//     #box(image("Figuren/Zonnecel_foto.png", width: 75.0%))
//   ],
//   caption: [Een zonnecelmodule.],
//   kind: image,
// ) #label("zonnecel--fig:zonnecel")

Zonnecellen spelen een steeds belangrijkere rol in de energietransitie, doordat zij zonlicht direct omzetten in elektrische energie zonder CO#sub[2]-uitstoot. Binnen de technische natuurkunde vormt het begrijpen van de werking, het rendement en het systeemgedrag van zonnecellen een essentieel onderdeel van duurzame technologieontwikkeling. De prestatie van een zonnecel hangt af van factoren zoals de bandkloof, de intensiteit van het licht en interne verliezen, en kan experimenteel worden onderzocht door spanning en stroom te meten bij verschillende belastingen.


#heading(level: 1, numbering: none)[Theorie]

Een fotovoltaïsche (PV) zonnecel is in essentie een belichte pn-junction. Een pn-junction wordt gemaakt door één stuk halfgeleidermateriaal aan de ene kant p-type te doteren (met acceptoren) en aan de andere kant n-type (met donoren). In het p-gebied is de ladingsdragerdichtheid van gaten hoog, terwijl in het n-gebied de elektronen domineren. Zodra deze twee regio's met elkaar in contact staan, diffunderen elektronen vanuit het n-gebied naar het p-gebied en diffunderen gaten de andere kant op. Hierdoor blijft in het grensvlak een gedepleteerde (#emph[depletion zone]) laag achter: een gebied waar vrijwel geen vrije ladingsdragers meer aanwezig zijn.

Deze depletion zone bevat wel vaste, geïoniseerde donoren (positief) en acceptoren (negatief), waardoor er een intern elektrisch veld ontstaat dat de diffusie stopt. Dit veld vormt de basis van de pn-overgang. In een zonnecel zorgt juist dit veld ervoor dat nieuw gegenereerde elektronen en gaten, door de absorptie van fotonen, uit elkaar worden getrokken en richting de n- en p-zijde bewegen. Wanneer de externe stroomkring wordt gesloten, kan de cel stroom leveren. Deze fotogegenereerde stroom is dus lichtafhankelijke stroom $I_(upright(p h))$.

#figure(
  [
    #box(image("Figuren/Zonnecel_schematisch.png", width: 48.0%))
  ],
  caption: [Schematische weergave van een zonnecel.],
  kind: image,
) #label("zonnecel--fig:PV_schematisch")

#heading(level: 2, numbering: none)[Belasting en stroom-spanningskarakteristiek]

De stroom-spanningskarakteristiek (I-V-curve) beschrijft bij een gegeven belichting en celtemperatuur de stroom $I$ die de zonnecel bij elke klemspanning $V$ kan leveren. Voor een ohmse belasting met weerstand $R$ geldt bovendien $V = I R$. De combinatie van spanning en stroom die aan beide verbanden voldoet, heet het werkpunt.

Bij een grote belastingsweerstand ligt het werkpunt bij een hoge spanning en een kleine stroom. Bij een kleinere weerstand verschuift het werkpunt langs dezelfde curve naar een lagere spanning en een grotere stroom. Een verandering in belichting of celtemperatuur kan de curve zelf veranderen.

De curve heeft twee kenmerkende eindpunten. Bij *open klem* is de stroomkring onderbroken en geldt $I = 0$. De klemspanning heet de openklemspanning $V_(upright(o c))$. Bij *kortsluiting* zijn de aansluitingen rechtstreeks verbonden en geldt $V = 0$. De stroom heet dan de kortsluitstroom $I_(upright(s c))$.

#heading(level: 2, numbering: none)[Elektrisch model van de zonnecel]

#figure(
  [
    #include "Figuren/zonnecel_model.typ"
  ],
  caption: [Equivalent elektrisch model van een zonnecel met fotostroombron $I_(upright(p h))$, diode $I_D$, uitgangsstroom $I$ en spanning $V$ over de variabele belasting $R$.],
  kind: image,
) #label("zonnecel--fig:zonnecel_schakeling")

Het elektrisch gedrag van een zonnecel wordt doorgaans beschreven met het één-diode-model (Figuur~#ref(label("zonnecel--fig:zonnecel_schakeling"), supplement: none)). De fotostroom $I_(upright(p h))$ werkt als een spanningsonafhankelijke stroombron, terwijl de diode het spanningsafhankelijke recombinatiepad vormt. Uit de knooppuntvergelijking volgt: #math.equation(block: true, numbering: "(1)", $I = I_(upright(p h)) - I_D .$) De diodestroom wordt beschreven door de wet van Shockley#footnote[De benaming “de wet van Shockley'' verdient enige nuance. Hoewel William Shockley een belangrijke bijdrage leverde aan de halfgeleiderfysica, is hij later bekend geworden om zijn controversiële en onwetenschappelijke uitspraken over intelligentie en ras. Deze opvattingen staan haaks op de waarden van de academische gemeenschap. Om die reden kiezen sommige instellingen ervoor om de betreffende diodevergelijking neutraal te benoemen, bijvoorbeeld als de ideale diodevergelijking of de pn-overgangsvergelijking.]: #math.equation(block: true, numbering: "(1)", $I_D = I_0 (e^(frac(q V, n k T)) - 1) \,$) zodat de volledige I-V-relatie van de zonnecel wordt: #math.equation(block: true, numbering: "(1)", $I = I_(upright(p h)) - I_0 (e^(frac(q V, n k T)) - 1) .$)

#block(
  breakable: false,
)[Het bovenstaande ideale model verwaarloost serie- en lekweerstanden. Hierin zijn $I_0$ de verzadigingsstroom, $q$ de elementaire lading, $n$ de idealiteitsfactor, $k$ de constante van Boltzmann en $T$ de absolute temperatuur. Voor een module met $N_s$ identieke cellen in serie wordt de noemer in de exponent $n N_s k T$.]

De twee uiterste punten van de I-V-curve volgen direct uit dit model. Bij $V = 0$ is de diodestroom in dit model nul en geldt: #math.equation(block: true, numbering: none, $I_(upright(s c)) = I_(upright(p h)) .$) Bij open klem is $I = 0$ en loopt de volledige fotostroom door de diode. Voor de openklemspanning geldt #math.equation(block: true, numbering: "(1)", $V_(upright(o c)) = frac(n k T, q) ln(I_(upright(p h)) / I_0 + 1) .$)

#heading(level: 2, numbering: none)[Vermogen en maximum power point]

Het elektrische vermogen dat de zonnecel aan de belasting levert, volgt bij ieder werkpunt uit #math.equation(block: true, numbering: none, $P = I V .$) De P-V-curve beschrijft dit vermogen als functie van de klemspanning.

Zowel bij open klem als bij kortsluiting is het geleverde vermogen nul, omdat één van de factoren nul is. Tussen deze eindpunten ligt een werkpunt waarbij het vermogen maximaal is. Dit heet het #emph[maximum power point], met spanning $V_(upright(m p p))$, stroom $I_(upright(m p p))$ en vermogen #math.equation(block: true, numbering: none, $P_(upright(m p p)) = V_(upright(m p p)) I_(upright(m p p)) .$) De bijbehorende belastingsweerstand is $R_(upright(m p p)) = V_(upright(m p p)) / I_(upright(m p p))$. In commerciële PV-systemen wordt dit werkpunt automatisch gevolgd door de omvormer.

#heading(level: 2, numbering: none)[Fill factor en rendement]

De #emph[fill factor] (FF) karakteriseert de vorm van de I-V-curve. Het product $V_(upright(o c)) I_(upright(s c))$ is de oppervlakte van de rechthoek die door de twee eindpunten wordt begrensd. De rechthoek met zijden $V_(upright(m p p))$ en $I_(upright(m p p))$ heeft een oppervlakte gelijk aan het maximale vermogen. De verhouding is #math.equation(block: true, numbering: "(1)", $F F = frac(P_(upright(m p p)), V_(upright(o c)) I_(upright(s c))) times 100 % .$) De FF geeft daarmee aan hoe rechthoekig de I-V-curve is.

Het rendement vergelijkt het maximale elektrische vermogen met het optische vermogen dat op het actieve celoppervlak valt, $P_(upright(i n))$. Het rendement volgt uit #math.equation(block: true, numbering: "(1)", $eta = P_(upright(m p p)) / P_(upright(i n)) times 100 % .$)


#voorbereiding(title: [Voorbereiding])[
  + Bekijk de volgende voorbereidingsfilmpjes (#link("https://www.youtube.com/watch?v=xKxrkht7CpY")[video 1], #link("https://www.youtube.com/watch?v=4BX2mEQf09c&t=162s")[video 2] en #link("https://www.youtube.com/watch?v=IkVLQALtdQw")[video 3]).
  + Download #link("https://thonny.org/")[#underline[Thonny]] voor je besturingssysteem en installeer het programma op je laptop.
  + Open de #link("https://github.com/HvA-TN/Practica/tree/main/leerjaar_2/practicum2_2")[#underline[GitHub-map van practicum 2.2]] en clone/download de Python-bestanden.
  + Maak de opdracht `classes.pdf` uit de DLO en voeg je uitwerking toe aan je labjournaal. Zorg dat je de code op je laptop hebt staan. De docent controleert dit.

  + Maak een meetplan voor bepalen van het vermogen van een zonnecel. #footnote[Zie Brightspace voor een korte uitleg over een meetplan.]. Formuleer het hoofddoel/onderzoeksvraag, geef een theoretische verwachting en maak een meetstrategie.

  + Maak een duidelijke opstelling voor het doormeten van een zonnecel.

  + Bedenk alvast wat je zou willen onderzoeken aan zonnecellen in serie of parallel.

]

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Practicum I: handmatige meting]

De materialen voor beide meetopstellingen staan in #link(<zonnecel-materialen>)[bijlage B].

#opdracht(title: [Opdracht 0 — Opstelling en controle])[
  + Plaats de zonnecel in de meetopstelling en zorg voor
    een zo homogeen mogelijke belichting. Controleer dit
    door de lichtintensiteit op verschillende posities
    te meten.
  + Meet de volledige $I$-$V$-karakteristiek door de
    belasting systematisch te variëren. Registreer
    minimaal 10 meetpunten met voor elk meetpunt de
    spanning $V$, stroom $I$ en belastingsweerstand $R$.

  + Maak de $I$-$V$- en $P$-$V$-curve.

  + Bepaal uit deze curves:
    - De kortsluitstroom $I_"sc"$ en openklemspanning
      $V_"oc"$ inclusief onzekerheden.
    - Het maximum power point
      ($P_"mpp"$, $V_"mpp"$, $I_"mpp"$ en $R_"mpp"$).
]




#pagebreak()

#heading(level: 1, numbering: none)[Van handmatige naar automatische I-V-meting]

In practicum I belicht je de zonnecel met een lamp. Je stelt de belastingsweerstand in, leest de stroom door de belasting en de spanning over de cel af en noteert het meetpaar. Voor het volgende punt op de I-V-curve herhaal je deze handelingen bij een andere weerstand. De automatische opstelling voert dezelfde meetcyclus uit. De lamp en de zonnecel vervullen dezelfde rol als in practicum I. De veranderingen zitten in de belasting, de meters en de bediening.

#heading(level: 2, numbering: none)[Van instelbare weerstand naar MOSFET]

In de handmatige opstelling bepaalt de instelbare weerstand hoeveel
stroom de belichte zonnecel levert. In de automatische opstelling
wordt deze weerstand vervangen door een MOSFET (type IRLZ44N).
De belastingsstroom loopt door het kanaal tussen de drain en de source.
De derde aansluiting, de gate, bepaalt in welke mate dit kanaal geleidt.

De source is verbonden met de minpool van de zonnecel en met massa.
De spanning op de gate ten opzichte van massa is daardoor gelijk aan
de gate-sourcespanning $U_"GS"$.

#linebreak()

Bij een gatespanning van nul geleidt de MOSFET vrijwel niet.
De zonnecel levert dan vrijwel geen stroom en de klemspanning ligt
dicht bij de openklemspanning. Wanneer de gatespanning toeneemt en
de MOSFET sterker gaat geleiden, neemt de stroom toe en daalt de
klemspanning. Zo verschuift het werkpunt langs de I-V-curve.

De belastingsstroom wordt geleverd door de zonnecel. De gate stuurt
de geleiding van de MOSFET, maar voert in stationaire toestand
vrijwel geen stroom.

#linebreak()

Door de gatespanning te variëren, verandert de effectieve
belastingsweerstand die de zonnecel ziet. Voor $I > 0$ geldt:

$ R_"eff" = U_"PV" / I $

Hierbij is $U_"PV"$ de klemspanning van de zonnecel en $I$ de
geleverde stroom. Naarmate de MOSFET sterker geleidt, wordt de
effectieve belastingsweerstand kleiner. Let op, de MOSFET gedraagt zich niet als een Ohmse weerstand: je zult het precieze gedrag moeten afleiden uit het respons van de zonnecel.

#heading(level: 2, numbering: none)[Van handbediening naar gatespanning — de MCP4725]

De computer geeft een gewenste instelling door als getal. De MCP4725 is een digitaal-analoogomzetter (DAC) die van dat getal een spanning maakt. Zijn uitgang is rechtstreeks verbonden met de gate van Q1. Bij een voedingsspanning van 3,3 V geeft de 12-bits DAC voor een code $d$ tussen 0 en 4095 idealiter

$ U_"GS" approx U_"DAC" = d / 4096 dot 3.3 "V". $

Gelijke stappen in code geven dus gelijke stappen in gatespanning. Hoeveel de stroom daarbij verandert, hangt af van de geleiding van Q1 én van de karakteristiek van de zonnecel. De effectieve belastingsweerstand volgt daarom uit het gemeten werkpunt. Bij 4 V en 0,10 A is die bijvoorbeeld 40 Ω.

#heading(level: 2, numbering: none)[Van twee meters naar één meetmodule — de INA226]

De INA226 neemt beide metingen over. Voor de stroommeting loopt de stroom van PV+ via een kleine, bekende weerstand op de module (de shunt) naar de drain van Q1. Via de source keert de stroom terug naar PV−. De module meet de spanningsval over de shunt tussen IN+ en IN−. Voor de stroom geldt

$ I = (U_"IN+" - U_"IN−") / R_"shunt". $

Voor de spanningsmeting heeft de module een aparte ingang, VBUS. In deze opstelling is VBUS samen met IN+ verbonden met PV+, terwijl GND aan PV− ligt. De busspanning is dan precies de spanning die de voltmeter in practicum I over de cel aangaf. Een juiste stroomwaarde vereist de shuntwaarde van de gebruikte module. De pinverbindingen staan in #link(<zonnecel-pinnen>)[bijlage A].

#heading(level: 2, numbering: none)[Van aflezen en noteren naar besturing met de Pico]

Het meetprogramma draait op de Raspberry Pi Pico. De Pico stuurt de DAC-code naar de MCP4725 en leest vervolgens de INA226 uit. Beide modules delen dezelfde I²C-verbinding met een datalijn (SDA) en een kloklijn (SCL). Elke module heeft een eigen adres. De Pico schrijft de meetreeks naar een bestand. Via USB kun je in Thonny waarden bekijken en het bestand naar de computer kopiëren.

#linebreak()

De printplaat (PCB) verbindt de onderdelen volgens @zonnecel--fig:pcb. De Pico levert 3,3 V aan de modules. R1 en R2 trekken de I²C-lijnen naar deze voedingsspanning wanneer de lijnen vrij zijn. C1 en C2 stabiliseren de voeding bij de modules.

#figure(
  [#include "Figuren/Zonnecel_mosfet.typ"],
  caption: [Automatische meetopstelling. De belastingsstroom loopt van de zonnecel via de shunt en Q1 terug naar de cel. De Pico stuurt Q1 aan via de DAC en leest spanning en stroom uit via de INA226.],
) <zonnecel--fig:pcb>

#heading(level: 2, numbering: none)[Van één werkpunt naar een meetreeks]

Voor het eerste werkpunt zet de software de DAC op nul. De DAC kan bij inschakelen een opgeslagen instelling herstellen. Daarom voert de Pico bij de initialisatie `cel.reset()` uit. De melding in Thonny bevestigt dat het programma DAC-code 0 heeft verstuurd. Bij iedere volgende stap stelt de Pico de nieuwe DAC-code in. Eerst stabiliseert het werkpunt, daarna is tijd nodig voor een volledige nieuwe meting van de INA226. Die tijd hangt af van de conversietijd en de ingestelde middeling. Pas dan horen de opgeslagen spanning en stroom bij de nieuwe code. Na afloop of bij afbreken gaat de DAC terug naar nul.

De opeenvolgende meetparen vormen de I-V-curve. Bij de hoogste toegestane code kunnen de MOSFET, shunt en bedrading nog een merkbare spanningsval veroorzaken. De maximale gatespanning is hier circa 3,3 V, zodat de resterende klemspanning bepaalt hoe dicht het laatste werkpunt bij kortsluiting ligt. De vrijgegeven meetgrenzen houden onder meer rekening met het shuntmeetbereik (circa ±81,92 mV), de koeling en de toegestane combinatie van spanning en stroom door de MOSFET bij continue belasting. Het vermogen dat Q1 daarbij in warmte omzet is $P_"Q1" = U_"DS" I$.

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[Practicum II: Automatisering van de meting]


De schakelschema’s in #link(<zonnecel-schemas>)[bijlage C] laten zien hoe de belasting en de meetmodule zijn aangesloten. De software bestaat uit vier modules die je vanuit je eigen `main.py` gebruikt. Een module is een Python-bestand dat je met `import` in je programma laadt.

De modules `mcp4725.py` en `ina226.py` sturen de DAC aan en lezen de sensor uit. Met `zonnecel.py` meet je één werkpunt en met `datalogger.py` schrijf je de resultaten naar een CSV-bestand. In `main.py` bepaal je de volgorde van de metingen. Zie #link(<zonnecel-classes>)[bijlage E] voor een voorbeeld van een class en een methode.

#include "Figuren/zonnecel_software_architectuur.typ"

#opdracht(title: [Opdracht 0 — Bereid de Pico voor])[
  + Schakel de voeding uit en sluit de sensor aan. Laat de zonnecel losgekoppeld. Verbind de Pico via USB met de computer.
  + Kies in Thonny de interpreter MicroPython (Raspberry Pi Pico) en selecteer de poort van je Pico. Stop een eventueel lopend programma.
  + Open in Thonny Beeld → Bestanden. Selecteer in de map `Raspberry Pi` de vier modules `mcp4725.py`, `ina226.py`, `zonnecel.py` en `datalogger.py` én de scanner `i2c_scanner.py`. Klik met rechts en upload ze naar de hoofdmap van de Pico. Controleer of alle vijf bestanden daar staan. In opdracht 1 maak je zelf `main.py`.
]

#pagebreak(weak: true)

#opdracht(title: [Opdracht 1 — Controleer de I²C-adressen en meet het eerste werkpunt])[
  + Open in Thonny `i2c_scanner.py` vanuit de hoofdmap van de Pico. Klik op de groene knop ‘Voer huidige script uit’. Noteer in de Shell de GPIO-nummers voor SDA en SCL en de twee I²C-adressen volgens #link(<zonnecel-scanner>)[bijlage F]. De adressen kunnen verschillen. Herhaal de scan bij een andere print of module. Ontbreekt een adres of is de uitkomst onduidelijk? Controleer dan eerst de aansluitingen met de docent.
  + Kies Bestand → Nieuw en neem het eerste codeblok over. Vul `SDA_PIN`, `SCL_PIN`, `DAC_ADRES` en `INA_ADRES` in met de scanresultaten. Controleer de instellingen voor de voedingsspanning en de shuntwaarde. Sla het bestand op als `main.py` in de hoofdmap van de Pico.
  + Open `main.py` en klik op de groene uitvoerknop. Vergelijk de adressen in de Shell met je scanresultaten. Ga verder als beide adressen overeenkomen en je de melding `Initialisatie voltooid. DAC-code: 0` ziet. Controleer bij een fout de vier instellingen uit stap 2.
  + Koppel de USB-voeding los. Dek de zonnecel af en sluit de cel met de juiste polariteit aan. Verbind de Pico opnieuw via USB. Herhaal stap 3 voordat je de cel belicht.
  + Voeg het tweede codeblok toe onder de initialisatie en sla `main.py` op. Belicht de cel zoals bij de handmatige meting. Klik op de groene uitvoerknop en noteer de spanning en stroom bij DAC-code 0. Herhaal dit voor enkele andere vrijgegeven waarden van `DAC_waarde`.
]

// Toon alleen de initialisatie. De studenten schrijven zelf de meetlus.
#import "zonnecel_code.typ": initialisatie, werkpunt
#jupytercode([main.py — Initialisatie en adrescontrole])[
  #set par(leading: 0.35em)
  #raw(initialisatie, lang: "python", block: true)
]

#jupytercode([main.py — Eén werkpunt bij DAC-code nul])[
  #werkpunt
]

#opdracht(title: [Opdracht 2 — Programmeer en bewaar de meetreeks])[
  + Vervang in `main.py` het blok voor één werkpunt door een `for`-lus voor de hele I-U-curve. Behoud de initialisatie. Zet de lus in een `try`-blok en roep in `finally` de methode `cel.reset()` aan. Zo keert de belasting ook bij afbreken terug naar nul.
  + Gebruik `range` om de ondergrens, bovengrens en stapgrootte van de DAC-code te kiezen.
  + Voeg bovenaan `from datalogger import DataLogger` toe. Maak vóór de lus een `DataLogger` met een eigen bestandsnaam en kolomnamen. Start de logger vóór de eerste meting met `logger.start()`. Schrijf in elke stap de DAC-code en de vier waarden weg met `logger.log(...)`. Sluit het bestand in het `finally`-blok met `logger.stop()`.
  + Start `main.py` met de groene uitvoerknop. Download na de meting het CSV-bestand via Beeld → Bestanden naar je analysemap op de computer. Kies in Thonny de lokale Python-interpreter en lees het bestand in met pandas. Zie #link(<zonnecel-csv>)[bijlage D]. Kies voor de volgende meting weer MicroPython (Raspberry Pi Pico).
]

#jupytercode([MicroPython — De meetlus])[
  ```python
  stap_dac = ...
  ondergrens = ...
  bovengrens = ...
  try:
      for ... in ...:
          # Roep de meting aan.
          # Print de gemeten DAC-waarde, spanning en stroom.
  finally:
      cel.reset()
  ```
]

#jupytercode([MicroPython — Datalogger])[
  ```python
  BESTANDSNAAM = ...  # Kies een eigen naam voor het CSV-bestand.
  logger = DataLogger(BESTANDSNAAM,["DAC", "U_DAC_V", "U_V", "I_mA", "P_W"])
  logger.start()

  try:
      for ... in ...:
          # Roep de meting aan.
          # Print de gemeten DAC-waarde, spanning en stroom.

          logger.log(waarde, U_dac, U, I, P / 1000)  # I in mA, P in W
  finally:
      try:
          cel.reset()
      finally:
          logger.stop()
  ```
]

#opdracht(title: [Opdracht 3 — Herhaalmetingen en analyse van de zonnecel])[
  + Meet minstens drie reeksen. Kies met een proefmeting minstens 50 verschillende werkpunten, met extra punten rond de knik. Gebruik daarna voor elke reeks dezelfde DAC-codes, volgorde en wachttijd. Houd de belichting gelijk en sla elke reeks apart op.
  + Bepaal de gemiddelde reeks en de meetonzekerheid. Bereken voor elk meetpaar het vermogen $P = U I$ met de stroom in milliampère. Groepeer de herhalingen per DAC-code. Bereken voor $U$, $I$ en $P$ telkens het gemiddelde, de standaardafwijking $s$ en de standaardfout van het gemiddelde $s / sqrt(n)$, met $n$ het aantal herhalingen. Geef aan welke onzekerheid je foutbalken weergeven. Bespreek ook één mogelijke systematische fout die door middelen blijft bestaan.
  + Maak de I-U-curve en pas een fit toe. Zet de gemiddelde stroom uit tegen de gemiddelde spanning, met foutbalken. Fit het één-diodemodel $I(U) = I_"ph" - I_0 (exp(U/a) - 1)$ aan de gemiddelde reeks, bijvoorbeeld met `scipy.optimize.curve_fit`. Rapporteer de drie fitparameters met eenheden. Teken de fit als lijn en de handmatige meting uit practicum I als losse punten. Waar komen ze binnen de meetonzekerheid overeen?
  + Bepaal de kortsluitstroom $I_"sc"$ bij $U = 0$ en de openklemspanning $U_"oc"$ bij $I = 0$. Markeer beide op de I-U-curve. Geef per waarde aan of je het eindpunt hebt gemeten of met de fit hebt geschat. Ligt het buiten het meetbereik, vermeld dan hoe ver je extrapoleert en hoe betrouwbaar die schatting is.
  + Maak de P-U-curve en bepaal het maximale vermogenspunt. Zet het gemiddelde vermogen met foutbalken uit tegen de gemiddelde spanning. Teken ook $P(U) = U I_"fit"(U)$. Zoek het maximum van deze curve binnen het gemeten spanningsbereik en markeer het in de grafiek. Rapporteer $U_"mpp"$, $I_"mpp"$ en $P_"mpp"$ met eenheden. Vergelijk met het grootste gemiddelde vermogen uit de metingen.
]

#pagebreak(weak: true)
#opdracht(title: [Eindopdracht — Zonnecellen in serie of parallel])[
  Onderzoek welk effect het heeft als je meerdere zonnecellen in serie of parallel schakelt. Kies zelf welke schakeling je onderzoekt of vergelijk beide.

  + Formuleer een onderzoeksvraag en leg uit wat je verwacht. Je kunt bijvoorbeeld kijken naar de vorm van de I-V-curve of naar het maximale vermogen dat de combinatie levert.
  + Ontwerp en voer je eigen meting uit. Kies een referentie waarmee je het effect zichtbaar kunt maken, bijvoorbeeld één zonnecel onder dezelfde belichting.
  + Beantwoord je onderzoeksvraag met je meetresultaten. Bespreek of het gevonden verschil overeenkomt met je verwachting en hoe de meetonzekerheid je conclusie beïnvloedt.
]

#afronding(title: [Afronding])[
  + Zet de gevonden figuren in je digitaal labjournaal en maak een duidelijk onderschrift waarin je uitlegt wat de figuren laten zien.

  + Vul de onderdelen Resultaten en Discussie aan in je labjournaal. Vermeld je eindresultaat met de onzekerheid en bespreek kort of de waarde realistisch en betrouwbaar is.

]

#pagebreak(weak: true)

#let bijlagetabel(columns: auto, ..inhoud) = table(
  columns: columns,
  stroke: none,
  inset: (x: 5pt, y: 4pt),
  table.hline(stroke: 0.9pt),
  table.hline(y: 1, stroke: 0.45pt),
  ..inhoud,
  table.hline(stroke: 0.9pt),
)

#heading(level: 1, numbering: none)[Bijlage A — Pinverbindingen] <zonnecel-pinnen>

De nummers bij J1 en J2 zijn connectorpinnen uit PCB_schema_V1, niet de pinnummers van de losse IC’s. Controleer bij een andere module de opschriften en pinvolgorde. De Pico-kolom noemt de fysieke headerpin en waar nodig het GPIO-nummer.

*Let op.* Deze tabel geldt voor PCB_schema_V1. Controleer de GPIO-nummers en de I²C-adressen van jouw opstelling met de scanner in #link(<zonnecel-scanner>)[bijlage F].

#{
  set text(size: 9pt)
  set par(leading: 0.55em)
  bijlagetabel(
    columns: (1.05fr, 1.15fr, 1.35fr),
    table.header([*Van / aansluiting*], [*Naar / aansluiting*], [*Functie*]),
    [Pico pin 36 (3V3)], [J1-1 (VDD), J2-8 (VCC)], [Voeding van beide modules: 3,3 V.],
    [Pico GND (bijv. pin 38)], [J1-2, J1-5, J2-7, Q1-3 en PV−], [Gemeenschappelijke massa; J1-5 is A0.],
    [Pico pin 26 (GPIO20)], [J1-4 (SDA), J2-6 (SDA)], [I²C-data; GPIO20 is niet fysieke pin 20.],
    [Pico pin 27 (GPIO21)], [J1-3 (SCL), J2-5 (SCL)], [I²C-klok.],
    [J1-6 (DAC OUT)], [Q1 pin 1 (gate)], [Analoge stuurspanning voor de belasting.],
    [PV+ (zonnecel)], [J2-1 (IN+) en J2-3 (VBS)], [Positieve stroomingang en busspanningsmeting.],
    [J2-2 (IN−)], [Q1 pin 2 (drain)], [Stroompad na de shunt op de module.],
    [Q1 pin 3 (source)], [GND / PV−], [Retour van de belastingsstroom.],
    [J2-4 (ALE / ALERT)], [Niet aangesloten], [Alarmuitgang niet gebruikt.],
    [R1 (4,7 kΩ)], [Tussen 3V3 en SDA], [Pull-up voor de datalijn.],
    [R2 (4,7 kΩ)], [Tussen 3V3 en SCL], [Pull-up voor de kloklijn.],
    [C1 (100 nF)], [Tussen J1-1 (VDD) en GND], [Ontkoppeling van de DAC-voeding.],
    [C2 (100 nF)], [Tussen J2-8 (VCC) en GND], [Ontkoppeling van de INA226-voeding.],
    [Computer USB], [USB-aansluiting Pico], [Voeding en uitwisseling van opdrachten en meetwaarden.],
  )
}

VBS is de moduleaansluiting voor VBUS. De tabel volgt de verbinding met IN+ aan PV+. Controleer deze verbinding op de gebruikte module; alleen dan geldt zonnecelspanning = gemeten busspanning. Bij Q1 gelden gate = 1, drain = 2 en source = 3; controleer de montagerichting met de datasheet.

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Bijlage B — Materialenlijst] <zonnecel-materialen>

Benodigdheden per opstelling. De elektronische belasting en meetmodule zijn al op de print gemonteerd.

#bijlagetabel(
  columns: (auto, 1fr),
  table.header([*Aantal*], [*Materiaal*]),
  [1], [Zonnecel of zonnecelmodule met aansluitdraden],
  [1], [Lamp met voeding en houder],
  [1 set], [Instelbare belasting en meters voor de handmatige I-V-meting],
  [1], [Bestukte zonnecelprint met Raspberry Pi Pico, MCP4725, INA226 met shunt en IRLZ44N],
  [1], [USB-datakabel voor de Pico],
  [1], [Computer met Thonny en Python voor de analyse],
  [1 set], [Houders en liniaal of meetlint],
  [Optioneel], [Gekalibreerde instralingsmeter voor de rendementsbepaling],
)

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Bijlage C — Versimpelde schakelingen] <zonnecel-schemas>

#figure(
  [#include "Figuren/Zonnecel_mosfet3.typ"],
  caption: [De variabele weerstand dient als instelbare belasting van het zonnepaneel, onafhankelijk van de Raspberry Pi Pico. De INA226 bepaalt de stroomsterkte via het spanningsverschil over de shuntweerstand ($Delta U = U_"IN+" - U_"IN-"$). Via VBUS wordt de spanning ten opzichte van GND gemeten.],
) <zonnecel--fig:pcb_3>


#figure(
  [#include "Figuren/Zonnecel_mosfet2.typ"],
  caption: [Zonnecelschakeling waarbij een MOSFET als elektronisch regelbare belasting fungeert. De Raspberry Pi Pico stuurt via de MCP4725-DAC de gatespanning van de MOSFET aan. Er worden geen stroom- of spanningsmetingen uitgevoerd. De MOSFET fungeert als elektronisch regelbare belasting van het zonnepaneel. Door de gatespanning met de DAC te variëren, verandert de geleiding van de MOSFET en daarmee de stroom die het zonnepaneel levert.],
) <zonnecel--fig:pcb_2>

#figure(
  [#include "Figuren/Zonnecel_mosfet4.typ"],
  caption: [Schakeling voor het meten van de stroom-spanningskarakteristiek van een zonnepaneel. De Raspberry Pi Pico regelt via de MCP4725-DAC en MOSFET de belasting, terwijl de INA226 de bijbehorende stroomsterkte en spanning meet.],
) <zonnecel--fig:pcb_4>

// #figure(
//   [#include "Figuren/Zonnecel_mosfet.typ"],
//   caption: [Schakeling voor het meten van de stroom-spanningskarakteristiek van een zonnepaneel. De Raspberry Pi Pico regelt via de MCP4725-DAC en MOSFET de belasting, terwijl de INA226 de stroomsterkte en spanning meet. Pull-upweerstanden zorgen voor een betrouwbare I²C-communicatie en ontkoppelcondensatoren stabiliseren de voedingsspanning.],
// ) <zonnecel--fig:pcb>

#figure(
  image("Figuren/PCB_schema_V1.png", width: 100%),
  caption: [PCB_schema_V1: Raspberry Pi Pico, DAC op J1, INA226-module op J2, IRLZ44N-belasting. De overige meetkanalen worden hier niet gebruikt. De interne schakelingen van de modules zijn niet getekend.],
) <zonnecel--fig:pcb-overzicht>


#pagebreak(weak: true)

#heading(level: 1, numbering: none)[Bijlage D — Meetbestanden inlezen met Python] <zonnecel-csv>

#heading(level: 2, numbering: none)[Lees één meetreeks in]

Bekijk de kopregel en één meetregel naast elkaar. In de kopregel zie je welk teken de kolomnamen scheidt (`delimiter`). In de meetregel zie je welk teken binnen een getal de decimalen aangeeft (`decimal`). Hieronder staan dezelfde spanning en stroom in twee gangbare formaten. Alleen de twee relevante kolommen zijn afgebeeld.

#bijlagetabel(
  columns: (1fr, 1fr, 2fr),
  table.header([*Kopregel*], [*Meetregel*], [*Instellingen voor pandas*]),
  [`U_V,I_mA`], [`0.52,12.4`], [`delimiter=",", decimal="."`],
  [`U_V;I_mA`], [`0,52;12,4`], [`delimiter=";", decimal=","`],
)

De Pico schrijft het eerste formaat. Kies in Thonny de lokale Python-interpreter met pandas. Sla het analysescript op je computer op in dezelfde map als het CSV-bestand en vul hieronder je bestandsnaam in. Klik op de groene uitvoerknop en controleer de eerste drie regels in de Shell.

#jupytercode([Python — Controleer de indeling])[
  ```python
  import pandas as pd

  meting = pd.read_csv("zonnecel.csv", delimiter=",", decimal=".")
  print(meting.head(3))
  print(meting.dtypes)
  ```
]

#heading(level: 2, numbering: none)[Header en footer]

- *Header.* Pandas leest de eerste regel als kolomnamen. Zonder kopregel gebruik je bijvoorbeeld `header=None, names=["U_V", "I_mA"]`.
- *Footer.* Met `skipfooter=1` sla je één afsluitregel over. Gebruik daarbij `engine="python"`.

#jupytercode([Python — Twee regels vóór de kopregel en één voetregel overslaan])[
  ```python
  instrument = pd.read_csv("instrument.csv", delimiter=";", decimal=",",
                           skiprows=2, skipfooter=1, engine="python")
  ```
]

Twee opties die bij meetdata vaak van pas komen: met `usecols=["U_V", "I_mA"]` lees je alleen de gevraagde kolommen in. Gebruikt het instrument `---` voor een ontbrekende waarde, geef dan `na_values=["---"]` mee. Met `meting.isna().sum()` tel je daarna de ontbrekende waarden per kolom.

#pagebreak(weak: true)

#heading(level: 2, numbering: none)[Meerdere bestanden vinden met glob.glob]

Stel dat de map `metingen` drie bestanden bevat: `serie_1.csv`, `serie_12.csv` en `parallel_1.csv`. Met een zoekpatroon kies je welke bestanden je wilt analyseren. Binnen een bestandsnaam staat `*` voor nul of meer tekens. Elk `?` staat voor precies één teken, bijvoorbeeld een cijfer of een letter.

#bijlagetabel(columns: (1fr, 2fr),
  table.header([*Patroon in de map metingen*], [*Geselecteerde bestanden*]),
  [`*.csv`], [Alle drie de bestanden],
  [`serie_*.csv`], [`serie_1.csv` en `serie_12.csv`],
  [`serie_?.csv`], [`serie_1.csv`],
  [`serie_??.csv`], [`serie_12.csv`],
)

In Python zet je de mapnaam vóór het patroon. Onderstaand voorbeeld selecteert de twee seriemetingen. Controleer het aantal en de bestandsnamen voordat je ze inleest met `pd.read_csv`.

#jupytercode([Python — CSV-bestanden in de map metingen vinden])[
  ```python
  import glob

  bestanden = sorted(glob.glob("metingen/serie_*.csv"))
  print(len(bestanden), "bestanden gevonden")
  print(bestanden[:3])
  ```
]

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[Componentdocumentatie]

- #link("https://www.microchip.com/en-us/product/mcp4725")[Microchip MCP4725]: DAC-overdracht, voeding, I²C en opstartgedrag.
- #link("https://www.ti.com/lit/ds/symlink/ina226.pdf")[Texas Instruments INA226-datasheet]: shunt- en busmeting, kalibratie en conversietijden.

- #link("https://www.infineon.com/assets/row/public/documents/24/49/infineon-irlz44n-datasheet-en.pdf")[Infineon IRLZ44N-datasheet]: pinfuncties, gate-aansturing en toelaatbare dissipatie.

- #link("https://www.infineon.com/technology/mosfets")[Infineon: werking van MOSFETs]: gatebesturing en werkgebieden.
- #link("https://www.nexperia.com/applications/interactive-app-notes/IAN50006_Power_MOSFETs_in_linear_mode")[Nexperia: MOSFETs als elektronische belasting]: verzadigingsgebied en dissipatie.

#pagebreak(weak: true)

#heading(level: 1, numbering: none)[Bijlage E — Classes en methoden in Python] <zonnecel-classes>

Met `class` definieer je een eigen type. Een vector in het vlak heeft twee componenten, $x$ en $y$. De class `vector` bewaart die componenten en heeft een *methode* om de lengte van de vector te berekenen. Een methode is een functie die binnen de class is gedefinieerd.

#jupytercode([Python — Een vector definiëren])[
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

#jupytercode([Python — De lengte opvragen])[
  ```python
  v = vector(3, 4)
  w = vector(0, 2)
  print(v.x)         # 3
  print(v.lengte())  # 5.0
  print(w.lengte())  # 2.0
  ```
]

*Een methode aanroepen.* Bij `v.lengte()` geeft Python het object vóór de punt door als `self`. Daarom blijven de haakjes bij deze aanroep leeg. De methode gebruikt de componenten van `v` en geeft met `return` de lengte terug. Bij `w.lengte()` voert Python dezelfde methode uit met de componenten van `w`.

#pagebreak(weak: true)
#heading(level: 1, numbering: none)[Bijlage F — I²C-scanner voor de Raspberry Pi Pico] <zonnecel-scanner>

Laat de zonnecel losgekoppeld en gebruik de print zonder extra randapparatuur. Open in Thonny via Beeld → Bestanden de scanner `i2c_scanner.py` op de Pico. Klik op de groene knop ‘Voer huidige script uit’ en bekijk de uitvoer in de Shell.

#jupytercode([i2c_scanner.py — Zoek de bus, de pinnen en de aangesloten modules])[
  #set par(leading: 0.29em)
  #show raw: set text(size: 9pt)
  #raw(read("Raspberry Pi/i2c_scanner.py").trim(), lang: "python", block: true)
]

*Voorbeeld.* De #link("https://docs.micropython.org/en/latest/library/machine.I2C.html")[scan] vindt op bus 0 twee adressen op hetzelfde pinpaar. Gebruik in `main.py` je eigen scanresultaat. `SoftI2C` heeft alleen GPIO-nummers nodig om de bus te kiezen.

#bijlagetabel(columns: (1fr, 1fr, 1.5fr),
  [Scanvoorbeeld], [Instelling in `main.py`], [Aansluiting of adresbereik],
  [`SDA: Pin(20)`], [`SDA_PIN = 20`], [Datalijn],
  [`SCL: Pin(21)`], [`SCL_PIN = 21`], [Kloklijn],
  [`0x40`], [`INA_ADRES = 0x40`], [#link("https://www.ti.com/lit/ds/symlink/ina226.pdf")[INA226] (`0x40` t/m `0x4F`)],
  [`0x60`], [`DAC_ADRES = 0x60`], [#link("https://ww1.microchip.com/downloads/aemDocuments/documents/MSLD/ProductDocuments/DataSheets/MCP4725-Data-Sheet-20002039E.pdf")[MCP4725] (`0x60` t/m `0x67`)],
)
