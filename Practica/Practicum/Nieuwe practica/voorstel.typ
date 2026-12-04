#import "../../styl.typ": stijl, praktikumtitle
#show: stijl.with(titel: "Voorstellen voor nieuwe practica", kop: "Technische Natuurkunde — Practicum")

#let materialen(..rijen) = table(
  columns: (1fr, auto, auto, auto),
  align: (left, right, right, right),
  table.header([Materiaal], [Aantal], [€/eenheid], [€ subtotaal]),
  ..rijen,
)

#heading(numbering: none)[Voorstellen voor nieuwe practica]

Het document bevat elf voorstellen. De drie vacuümpractica en het gecombineerde practicum over hydrauliek en pneumatiek zijn elk opgezet in drie onderdelen. Voor de CFD-opdrachten is een beschikbare solver verondersteld. Eventuele licentiekosten zijn buiten de ramingen gehouden.

De bedragen zijn indicatieve ramingen in euro voor één meetopstelling, inclusief geraamde btw en exclusief transport en personeelsuren. De posten zijn afgerond. Een computer is verondersteld aanwezig. De drie vacuümpractica kunnen een pomp en passend meet- en aansluitmateriaal delen als ze na elkaar worden uitgevoerd. De tabellen ramen elk practicum als zelfstandige opstelling. Optionele posten staan buiten het totaal.

Als prijsankers dienen een laboratoriumvacuümpomp en een digitale oscilloscoop van vergelijkbare klasse. De overige posten zijn begrotingsaannames en hangen af van uitvoering en aanwezige voorraad. #link("https://www.fishersci.de/shop/products/rotary-vane-vacuum-pump/10015450")[Fisher Scientific, Edwards RV3] · #link("https://www.eleshop.nl/rigol-dho804-oscilloscoop.html")[Eleshop, Rigol DHO804]

#outline(title: [Inhoud])

== Uitgewerkte practica Meet- en Regeltechniek

Deze drie practica zijn uitgewerkt voor het tweede jaar Technische Natuurkunde. Per practicum is 4 uur en 20 minuten voorzien voor uitvoering en eerste verwerking. De docentenversies bevatten uitwerkingen, voorbeeldresultaten en controles vóór ingebruikname.

#table(
  columns: (1fr, 1.35fr),
  table.header([Practicum], [Studentenhandleiding en docentuitwerking]),
  [Elektromechanische besturing en waterniveauregeling], [`Waterniveauregeling_relais.typ` \ `Waterniveauregeling_relais_docent.typ`],
  [Analoge elektronica en hardwarematige regeltechniek], [`Analoge_elektronica.typ` \ `Analoge_elektronica_docent.typ`],
  [Industriële besturing en PLC-programmering], [`PLC_besturing.typ` \ `PLC_besturing_docent.typ`],
)

In het eerste en derde practicum gebruik je dezelfde watertank, vier vlotters en twee afvoerpompen. In het tweede practicum vervangt een generatorspanning het niveausignaal. De Schmitt-trigger, het relais en het PLC-geheugen bewaren elk de schakeltoestand tussen twee drempels. De gebruikte elektronica, I/O-aansluitingen en hydraulische debieten worden per werkplek vastgesteld.

#praktikumtitle[Optische Fourier-imaging]

#heading(level: 2)[Theorie stap voor stap]


+ Bij coherente, uniforme verlichting is de veldamplitude achter het object evenredig met zijn transmissie $t(x,y)$. Een camera registreert de intensiteit, het kwadraat van de modulus van het veld.
+ Plaats het object in het voorste brandvlak van de eerste lens. In haar achterste brandvlak verschijnt de Fouriertransformatie. In de paraxiale benadering geldt $x_f = lambda f_1 nu_x$, met $nu_x$ de ruimtelijke frequentie in cycli per meter.
+ Een raster met periode $d$ heeft componenten op $nu_x = m / d$, met gehele orde $m$. Invullen geeft een afstand $Delta x_f = lambda f_1 / d$ tussen opeenvolgende ordes. Bereken uit de gemeten ordeafstand de rasterperiode.
+ De tweede lens reconstrueert het beeld met absolute vergroting $f_2 / f_1$. Een diafragma met straal $r$ laat frequenties door tot ongeveer $r / (lambda f_1)$. Als alleen de nulde orde doorgaat, verdwijnt het periodieke contrast in het ideale beeld.

#heading(level: 2)[Uitvoering en verwerking]


Meet de ordeafstand voor twee rasterperiodes. Vergelijk beelden met een open en een gesloten diafragma en verklaar het verschil aan de hand van de doorgelaten ordes. #link("https://jeulin.com/ovio_en/experiments/experiments-optics/fourier-optics-and-schlieren-photography/fourier-optics.html")[Voorbeeldopstelling voor Fourier-optica.]

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Onderwijslaser met voeding, houder en bundelstop], [1], [160–350], [160–350],
  [Lenzen met houders], [2], [70–160], [140–320],
  [Optische rail met dragers], [1], [200–550], [200–550],
  [Spleet- en rasterobjecten], [1], [60–180], [60–180],
  [Instelbaar diafragma met drager], [1], [75–200], [75–200],
  [Scherm en camera], [1], [100–300], [100–300],
  [*Totaal*], [], [], [*735–1.900*],
)

#praktikumtitle[Roosters in reële ruimte en Fourierruimte]

#heading(level: 2)[Theorie stap voor stap]


+ Bemonster het patroon op $N_x$ bij $N_y$ pixels. Met pixelafstand $Delta x$ is de vensterbreedte $N_x Delta x$. Opeenvolgende horizontale FFT-bins verschillen in frequentie met $1 / (N_x Delta x)$. Gebruik verticaal dezelfde redenering.
+ Een sinusvormig streeppatroon heeft twee pieken op frequenties $plus.minus 1/d$ loodrecht op de strepen. Bij een rechthoekig rooster liggen mogelijke pieken op $(m/d_x, n/d_y)$ voor gehele $m$ en $n$. De vorm en symmetrie van het patroon bepalen de piekhoogtes.
+ Een rotatie van het patroon roteert ook het spectrum. Centreer de nulfrequentie en toets de voorspelde piekposities in cycli per lengte-eenheid.
+ Bij een venster met een niet-geheel aantal perioden spreidt de piek zich uit over meerdere bins. Boven de Nyquistfrequentie $1 / (2 Delta x)$ verschijnen schijnbare lagere frequenties. Varieer vensterbreedte en pixelafstand afzonderlijk om lekkage en aliasing te onderscheiden.

#heading(level: 2)[Uitvoering en verwerking]


Maak streeppatronen en vierkante en rechthoekige roosters met NumPy. Gebruik een tweedimensionale FFT en centreer de nulfrequentie. Vergelijk piekafstand en rotatie met de voorspelling. Verklein daarna het venster of vergroot de pixelstap en vergelijk spectrale lekkage en aliasing.

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Bestaande computer], [1], [0], [0],
  [Python, NumPy en Matplotlib], [1], [0], [0],
  [*Totaal*], [], [], [*0*],
)

#praktikumtitle[Warmtecapaciteitsverhouding van een gas]

#heading(level: 2)[Theorie stap voor stap]


+ Neem een gasvolume $V$ bij absolute evenwichtsdruk $p$. Als de volumeverandering snel verloopt en warmte-uitwisseling beperkt blijft, geldt voor een ideaal gas bij benadering $p V^gamma = "constant"$, met $gamma = C_p / C_V$.
+ Lineariseer rond het evenwicht. Dan geldt $Delta p approx -gamma p Delta V / V$. Voor een kogel of zuiger met doorsnede $A$ die over afstand $x$ naar buiten beweegt, is $Delta V = A x$.
+ Vermenigvuldig de drukverandering met $A$ om de extra kracht te krijgen. De evenwichtskrachten vallen tegen elkaar weg. De terugdrijvende kracht is $-k x$, met veerconstante $k = gamma p A^2 / V$.
+ Voor bewegende massa $m$ volgt $T = 2 pi sqrt(m/k)$. Invullen en herschrijven geeft $gamma = 4 pi^2 m V / (p A^2 T^2)$. Meet meerdere perioden. Gebruik het totale gasvolume in evenwicht en bespreek wrijving, lekkage en warmte-uitwisseling.

#heading(level: 2)[Uitvoering en verwerking]


Meet meerdere perioden met een lichtpoort, bepaal de onzekerheid in $gamma$ en vergelijk met circa 1,40 voor lucht bij kamertemperatuur. Dit is een Rüchardt-opstelling. De functie van het genoemde rubberen tuitje is onduidelijk. Als het tuitje zelf vervormt of oscilleert, moet ook de mechanica daarvan worden gemodelleerd. #link("https://polus.utasphys.cloud.edu.au/syl/kya211/adiabatic/")[Rüchardt-opstelling van University of Tasmania.]

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Reservoir met passende precisiebuis en kogel of zuiger], [1], [300–850], [300–850],
  [Steun, afsluiter en aansluitmateriaal], [1], [80–250], [80–250],
  [Lichtpoort met tijdregistratie], [1], [100–300], [100–300],
  [Absolute drukmeter], [1], [60–200], [60–200],
  [Balans en schuifmaat], [1], [70–200], [70–200],
  [Handpomp voor uitvoering met lucht], [1], [25–80], [25–80],
  [*Totaal*], [], [], [*635–1.880*],
)

#praktikumtitle[Materiaaleigenschappen meten met ultrageluid]

#heading(level: 2)[Theorie stap voor stap]


+ De transducer stuurt een longitudinale puls het materiaal in. De overgang aan de achterwand reflecteert de puls. Bij evenwijdige oppervlakken kan de puls meerdere keren heen en terug lopen.
+ Twee opeenvolgende achterwandecho’s verschillen één extra heen- en terugweg van lengte $2d$. Meet hun tijdsverschil $Delta t$ en bereken $v_L = 2d / Delta t$. Een vaste vertraging van elektronica of koppellaag valt bij het tijdsverschil grotendeels weg.
+ Bepaal de dichtheid met $rho = m/V$. Voor een homogeen isotroop materiaal volgt de longitudinale modulus $M = rho v_L^2 = K + 4 mu / 3$, met bulkmodulus $K$ en schuifmodulus $mu$.
+ Met de voorgestelde transducer bepaal je $M$. Als ook de transversale snelheid $v_T$ gemeten wordt, volgt $mu = rho v_T^2$ en vervolgens $K = M - 4 mu / 3$. Vergelijk de uitkomsten per materiaal en neem de onzekerheid in dikte en echotijd mee.

#heading(level: 2)[Uitvoering en verwerking]


Meet dikte, massa en volume van vlakke proefstukken. Vergelijk geluidssnelheden en bepaal waar mogelijk de longitudinale modulus. Een Arduino kan de acquisitie aansturen. Gebruik een geschikte pulser/ontvanger en oscilloscoop voor het echosignaal.

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Contacttransducer voor pulsecho], [1], [100–350], [100–350],
  [Ultrasone pulser/ontvanger], [1], [500–1.800], [500–1.800],
  [Digitale oscilloscoop], [1], [450–700], [450–700],
  [Vlakke proefstukken], [3], [20–65], [60–195],
  [Koppelgel en geschikte signaalkabels], [1], [30–90], [30–90],
  [Schuifmaat en balans], [1], [70–200], [70–200],
  [Arduino voor aansturing, optioneel], [1], [25–45], [25–45],
  [*Totaal*], [], [], [*1.210–3.335*],
)

#praktikumtitle[Prismaspectroscopie]

#heading(level: 2)[Theorie stap voor stap]


+ De collimator maakt van het licht uit de spleet een vrijwel evenwijdige bundel. De brekingsindex $n(lambda)$ hangt af van de golflengte en bepaalt hoeveel elke spectraallijn afbuigt.
+ Noem de interne hoeken bij de twee grensvlakken $r_1$ en $r_2$ en de externe hoeken $i_1$ en $i_2$, steeds ten opzichte van de normaal. De prismageometrie geeft $r_1 + r_2 = alpha$ en $delta = i_1 + i_2 - alpha$.
+ Bij minimale deviatie is de lichtweg symmetrisch. Dan geldt $r_1 = r_2 = alpha / 2$ en $i_1 = i_2 = (alpha + delta_"min") / 2$. De wet van Snellius geeft $n(lambda) = sin((alpha + delta_"min") / 2) / sin(alpha / 2)$ ten opzichte van lucht.
+ Draai het prisma tot de lijn in de kijker van bewegingsrichting verandert. Kalibreer met de gemeten minima voor bekende lijnen. Interpoleer de onbekende golflengten binnen het kalibratiebereik en neem de hoekafleesfout en lijnbreedte mee.

#heading(level: 2)[Uitvoering en verwerking]


Meet de geometrische tophoek en de minimale deviatie voor bekende lijnen. Interpoleer de golflengten van een tweede lamp binnen het kalibratiebereik en onderbouw de identificatie met meerdere lijnen.

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Prismaspectrometer met spleet, collimator en kijker], [1], [450–1.300], [450–1.300],
  [Glazen prisma], [1], [60–180], [60–180],
  [Spectraallampen met bekende en te identificeren lijnen], [2], [50–150], [100–300],
  [Passende afgeschermde lampvoeding en houder], [1], [180–450], [180–450],
  [*Totaal*], [], [], [*790–2.230*],
)

#praktikumtitle[Gekwantiseerde geleiding in een goudcontact]

#heading(level: 2)[Theorie stap voor stap]


+ Bij lage meetspanning is $G = I/U$, met $U$ de spanning over het contact. Corrigeer zo nodig voor spanningsverlies over een serieweerstand.
+ In een contact van atomaire afmetingen draagt een beperkt aantal transportkanalen bij. Elk kanaal heeft een transmissiekans $tau_n$ tussen nul en één. De Landauerformule geeft $G = G_0 sum_n tau_n$, met $G_0 = 2 e^2 / h$. De factor twee komt van spindegeneratie.
+ Voor één volledig open kanaal volgt $G = G_0 approx 77.5$ µS, oftewel ongeveer 12,9 kΩ weerstand. Deels open kanalen geven waarden die van gehele veelvouden kunnen afwijken.
+ Als het contact breekt, herschikken de atomen zich. Daardoor verandert de transmissie sprongsgewijs. Normaliseer de meetwaarden op $G_0$ en vergelijk plateaus in individuele sporen met pieken in het histogram van herhaalde metingen.

#heading(level: 2)[Uitvoering en verwerking]


Maak en verbreek een goudcontact herhaaldelijk bij lage meetspanning. Registreer stroom en contactspanning, corrigeer zo nodig voor serieweerstand en maak een histogram over veel meetreeksen. De proef uit de oorspronkelijke beschrijving gaat vermoedelijk over het geleidingsquantum. #link("https://lampz.tugraz.at/~hadley/sem/contacts/Quantized_Conductance.pdf")[Onderwijsproef met gouddraden.]

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Fijne gouddraad en contacthouders], [1], [100–350], [100–350],
  [Afstelmechaniek met stabiele montage], [1], [100–350], [100–350],
  [Laagspanningsbron en stroommeetversterker], [1], [150–500], [150–500],
  [Tweekanaals oscilloscoop of geschikte acquisitie], [1], [450–700], [450–700],
  [Afscherming, kabels en kalibratieweerstanden], [1], [50–160], [50–160],
  [*Totaal*], [], [], [*850–2.060*],
)

#praktikumtitle[Akoestische levitatie met ultrageluid]

#heading(level: 2)[Theorie stap voor stap]


+ De uitgezonden en gereflecteerde golf lopen in tegengestelde richtingen. Hun superpositie vormt een staande golf met vaste drukknopen.
+ In de ideale vlakke staande golf liggen de knopen een halve golflengte uit elkaar. Uit $c = f lambda$ volgt $Delta z = c / (2 f)$. Bij 40 kHz en een geluidssnelheid van 343 m/s verwacht je ongeveer 4,3 mm.
+ De tijdgemiddelde akoestische stralingskracht kan een klein piepschuimbolletje nabij een knoop vasthouden. In verticaal evenwicht compenseert die kracht de zwaartekracht $m g$, waardoor het bolletje iets verschoven kan staan ten opzichte van de knoop.
+ Meet het hoogteverschil over meerdere stabiele posities en deel door het aantal tussenruimten. Vergelijk met $Delta z$. Bij verplaatsing van de reflector kan ook de veldsterkte veranderen, wat de stabiliteit beïnvloedt.

#heading(level: 2)[Uitvoering en verwerking]


Meet de afstand over meerdere zweefposities met een schaal of camera. Vergelijk met de voorspelling en meet hoe het instellen van de reflector de stabiliteit beïnvloedt.

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [40 kHz-transducers met passende driver of levitatiemodule], [1], [45–150], [45–150],
  [Reflector met verstelbare houder], [1], [35–130], [35–130],
  [Voeding], [1], [25–80], [25–80],
  [Piepschuimbolletjes en millimeterschaal], [1], [10–25], [10–25],
  [Camera voor positiemeting, optioneel], [1], [40–120], [40–120],
  [*Totaal*], [], [], [*115–385*],
)

#praktikumtitle[Pompsnelheid, leidingweerstand en gasbelasting]

#heading(level: 2)[Theorie stap voor stap]


+ Bij vast kamervolume $V$ en bijna constante gastemperatuur is de hoeveelheid gas evenredig met $p V$. Schrijf de gasbelasting $Q$ in Pa·m³/s. De pomp voert gas af met doorzet $S_"eff" p$, met $S_"eff"$ in m³/s.
+ De gasbalans is $V (dif p)/(dif t) = Q - S_"eff" p$. Als beide coëfficiënten ongeveer constant zijn, geldt $p(t) = p_"eind" + (p_0 - p_"eind") exp(-t/tau)$, met $tau = V / S_"eff"$ en $p_"eind" = Q / S_"eff"$. Fit het toepasselijke deel van de drukcurve.
+ Sluit de kamer af van de pomp. De afvoerterm valt weg en $Q = V (dif p)/(dif t)$. Vergelijk drukstijgsnelheden na verschillende pomptijden. Een afname kan wijzen op ontgassing. De helling meet de som van alle gasbronnen.
+ Een pompleiding veroorzaakt drukverlies. Als haar conductantie $C$ lokaal ongeveer constant is, geldt $1/S_"eff" approx 1/S_"pomp" + 1/C$. Vergelijk de uit de pompcurve afgeleide snelheid met de stationaire leidingmetingen en de bijbehorende CFD-drukval.

#heading(level: 2)[Uitvoering en verwerking]


1. Meet een pompcurve en fit een drukinterval waar het model bruikbaar is. 2. Herhaal met een langere of smallere leiding en meet de drukstijging na isolatie. 3. Herhaal na langer pompen om bijdragen van lekken en ontgassing te onderzoeken. De drukstijging geeft hun gezamenlijke bijdrage. #link("https://cds.cern.ch/record/1005061/files/p331.pdf")[CERN over de gasbalans.]

*CFD-koppeling.* Simuleer in de derde bijeenkomst de twee pompleidingen als een stationaire, compressibele gasstroming. Meet bij een stabiele gastoevoer de absolute druk aan beide uiteinden. Gebruik één meetpunt als randvoorwaarde en vergelijk de voorspelde drukval bij een onafhankelijk bepaald massadebiet met het andere meetpunt. Bepaal het massadebiet uit de drukstijging bij geïsoleerde pomp, met dezelfde gastoevoer en na correctie voor de gasbelasting zonder toevoer. Vergelijk ook twee maasgroottes. Gebruik voor het regimegetal $"Kn" = lambda_"mfp" / D$ de vrije weglengte bij de laagste lokale druk en de kleinste leidingdiameter. Neem gewone continuüm-CFD als uitgangspunt bij $"Kn" < 0.01$. Bij grotere waarden kan een slipmodel of een kinetisch model nodig zijn. #link("https://doc.comsol.com/6.3/doc/com.comsol.help.molec/molec_ug_modeling.5.02.html")[COMSOL over stromingsregimes.]

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Tweetraps draaischuifpomp], [1], [2.200–3.700], [2.200–3.700],
  [Vacuümkamer met bekend volume], [1], [550–1.500], [550–1.500],
  [Vacuümmeter met uitlezing en registratie], [2], [550–1.700], [1.100–3.400],
  [Afsluiter en doseer-/beluchtingsventiel], [1], [250–750], [250–750],
  [Twee pompleidingen met verschillende conductantie], [2], [90–260], [180–520],
  [Flensklemmen, afdichtingen en verloopstukken], [1], [120–350], [120–350],
  [*Totaal*], [], [], [*4.400–10.220*],
)

#praktikumtitle[Gasontlading en de wet van Paschen]

#heading(level: 2)[Theorie stap voor stap]


+ Een vrij elektron wint energie in het elektrische veld. Bij een voldoende energierijke botsing kan het een molecuul ioniseren. De nieuwe elektronen kunnen hetzelfde doen, zodat een lawine ontstaat.
+ De eerste Townsend-coëfficiënt $alpha_T$ geeft het gemiddelde aantal ionisaties per elektron per afgelegde meter. In een homogeen veld groeit een lawine over afstand $d$ met factor $exp(alpha_T d)$. Positieve ionen kunnen bij de kathode secundaire elektronen vrijmaken.
+ Met secundaire-emissiecoëfficiënt $gamma_s$ volgt voor zelfonderhoud $gamma_s (exp(alpha_T d) - 1) = 1$. Voor een gegeven gas is in deze benadering $alpha_T / p$ een functie van $E/p$. Met $E approx U/d$ hangt de doorslagspanning bij vaste elektrode-eigenschappen vooral af van $p d$.
+ Bij klein $p d$ zijn er weinig botsingen. Bij groot $p d$ vraagt de korte vrije weglengte een sterker veld voor ionisatie. Plot de doorslagspanning tegen $p d$ en toets of de twee meetreeksen op dezelfde curve met een minimum liggen.

#heading(level: 2)[Uitvoering en verwerking]


1. Controleer de afgeschermde opstelling en stabiliseer de druk. 2. Meet de doorslagspanning herhaaldelijk bij twee elektrodeafstanden met hetzelfde gas. 3. Zet de meetreeksen uit tegen $p d$ en bepaal het minimum als het meetbereik dit omvat. #link("https://web.physics.ucsb.edu/~lecturedemonstrations/Composer/Pages/88.03.html")[Gasontlading bij UC Santa Barbara.]

*CFD-koppeling.* Visualiseer met het leidingmodel uit het pompsnelheidspracticum waar drukgradiënten optreden bij het instellen van de gasdruk. Gebruik alleen meetpunten in een passend stromingsregime en breng de kamer voor de doorslagmeting op een stationaire druk met een constante gastoevoer en afpomping. Controleer of de druk tijdens de spanningsmeting voldoende constant blijft. De stromingssimulatie modelleert het gastransport. Gebruik de Paschen-curve voor de elektrische doorslag.

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Tweetraps draaischuifpomp], [1], [2.200–3.700], [2.200–3.700],
  [Ontladingskamer met elektroden en verstelbare afstand], [1], [650–1.800], [650–1.800],
  [Drukmeter passend bij het ontladingsbereik], [1], [550–1.700], [550–1.700],
  [Doseerventiel, afsluiter en vacuümfittingen], [1], [350–950], [350–950],
  [Stroombegrensde hoogspanningsvoeding en spanningsuitlezing], [1], [650–2.000], [650–2.000],
  [Afgeschermde behuizing met vergrendeling], [1], [300–900], [300–900],
  [*Totaal*], [], [], [*4.700–11.050*],
)

#praktikumtitle[Warmteverlies als functie van de gasdruk]

#heading(level: 2)[Theorie stap voor stap]


+ De verwarming levert elektrisch vermogen $P = U I$. Bij thermisch evenwicht verandert de opgeslagen warmte in het proefstuk niet meer. Dan geldt $P = P_"gas" + P_"steun" + P_"straling"$, waarbij de steunen ook de aansluitdraden omvatten.
+ Houd proefstuk- en wandtemperatuur zo constant mogelijk om veranderingen in geleiding via de steunen en in straling te beperken. Bij omgevingsdruk kan natuurlijke convectie bijdragen aan het warmtetransport door lucht.
+ Bij ongeveer constante temperatuur groeit de vrije weglengte ruwweg als $1/p$. Naarmate de vrije weglengte vergelijkbaar wordt met de spleet tussen proefstuk en wand neemt de warmteoverdracht door gas af en worden verdunde-gaseffecten belangrijk.
+ Als het vermogen bij lage druk een plateau $P_"laag"$ bereikt, schat dan $P_"gas"(p) approx P(p) - P_"laag"$. Vergelijk binnen het continuümregime met de CFD-warmtestroom. Gebruik de gemeten wandtemperatuur om te beoordelen of veranderende straling de vergelijking beïnvloedt.

#heading(level: 2)[Uitvoering en verwerking]


1. Meet het vermogen bij omgevingsdruk voor een vaste proefstuktemperatuur. 2. Herhaal bij stabiele drukken en registreer ook de wandtemperatuur. 3. Plot vermogen tegen druk op een logaritmische drukschaal, zoek een plateau en bespreek het effect van temperatuurdrift en warmteverlies door de aansluitdraden.

*CFD-koppeling.* Modelleer in de derde bijeenkomst de lucht rond het proefstuk bij omgevingsdruk en bij een lagere druk die nog binnen het continuümregime valt. Gebruik de gemeten proefstuk- en wandtemperatuur als randvoorwaarden en neem zwaartekracht mee voor natuurlijke convectie. Vergelijk de berekende warmtestroom door het gas met het gemeten vermogen boven het lagedrukplateau, als dat plateau bereikt is. Bepaal het Knudsengetal met de spleet tussen proefstuk en wand als lengteschaal en bespreek vanaf welke druk een model voor verdund gas nodig is.

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Tweetraps draaischuifpomp], [1], [2.200–3.700], [2.200–3.700],
  [Vacuümkamer met elektrische doorvoer], [1], [650–1.700], [650–1.700],
  [Drukmeter of combinatie voor het gekozen meetbereik], [1], [550–1.700], [550–1.700],
  [Afsluiter, doseerventiel en fittingen], [1], [350–950], [350–950],
  [Proefstuk, weerstandselement en isolerende steunen], [1], [50–180], [50–180],
  [Voeding en vermogensmeting], [1], [150–450], [150–450],
  [Twee temperatuursensoren met registratie], [1], [100–300], [100–300],
  [*Totaal*], [], [], [*4.050–8.980*],
)

#praktikumtitle[Hydrauliek en pneumatiek vergeleken]

#heading(level: 2)[Theorie stap voor stap]


+ Bereken de effectieve oppervlakken uit de zuigerdiameter $D$ en stangdiameter $d$. Aan de volle zijde is $A_1 = pi D^2 / 4$. Aan de stangzijde is $A_2 = pi (D^2 - d^2) / 4$.
+ Meet de overdruk aan beide poorten. Bij uitschuiven levert het medium idealiter $F = p_1 A_1 - p_2 A_2$. Vergelijk met de gemeten kracht. Bij langzaam bewegen geeft het verschil informatie over onder meer afdichtingswrijving.
+ Bij een vrijwel onsamendrukbare vloeistof volgt voor een gelijkmatige uitgaande slag $Q approx A_1 v$, afgezien van lekkage. Bij perslucht kan toegevoerde massa ook de druk en dichtheid verhogen. Snelheid hangt dan mede af van drukopbouw, belasting en smoring.
+ Bij kleine, langzame verplaatsingen met afgesloten poorten geldt per luchtkamer ongeveer $p_"abs" V = "constant"$. Lineariseer met volumeverandering van grootte $A x$. De veerstijfheid per kamer is dan $k approx p_"abs" A^2 / V$. Tel de bijdragen op en vergelijk met $Delta F / Delta x$. Bespreek bij hydrauliek ook slangvervorming en opgesloten lucht.

#heading(level: 2)[Uitvoering en verwerking]


Gebruik twee onderwijsopstellingen met dubbelwerkende cilinders, drukregeling, een instelbare debietbeperking en een geleide belasting. 1. Teken de twee schakelingen en meet bij drie drukinstellingen de kracht en de druk aan beide cilinderpoorten. 2. Meet voor verschillende ventielstanden de slagduur en verplaatsing. Meet bij hydrauliek ook het debiet en vergelijk de gemeten snelheid met $Q / A$. 3. Vergelijk de verplaatsing bij een kleine lastverandering met beide cilinders op een tussenpositie en de poorten afgesloten. Rapporteer de gemeten stijfheid van de gehele opstelling en bespreek de invloed van opgesloten lucht, slangen en afdichtingswrijving. #link("https://media.festo.com/media/202663_documentation.pdf")[Voorbeelden van onderwijssets voor hydrauliek en pneumatiek.]

#heading(level: 2)[Materialen en kosten per opstelling]


#materialen(
  [Hydraulisch onderwijsaggregaat met reservoir en drukbegrenzing], [1], [1.000–2.500], [1.000–2.500],
  [Hydraulische cilinder, stuurventiel, debietregeling en slangen], [1], [500–1.400], [500–1.400],
  [Persluchtbron met filter en drukregelaar], [1], [200–600], [200–600],
  [Pneumatische cilinder, stuurventiel, smoorventielen en slangen], [1], [180–550], [180–550],
  [Druksensoren, twee per medium], [4], [60–200], [240–800],
  [Hydraulische debietmeter], [1], [180–600], [180–600],
  [Kracht- en verplaatsingsmeting met registratie], [1], [250–850], [250–850],
  [Montageframe, geleide belasting en afscherming], [1], [200–650], [200–650],
  [*Totaal*], [], [], [*2.750–7.950*],
)

