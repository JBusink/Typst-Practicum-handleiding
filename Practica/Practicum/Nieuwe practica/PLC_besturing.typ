#import "../../styl.typ": *
#import "Figuren_Meet_en_Regeltechniek.typ": hydrauliek, ladder, functieblokken, scan, plc-toestand
#show: stijl.with(titel: "Industriële besturing en PLC", kop: "Technische Natuurkunde — Meet- en Regeltechniek")
#show: vergelijking_refs
#set math.equation(numbering: "(1)")

#praktikumtitle[Industriële besturing en PLC-programmering]
#heading(numbering: none)[Leerdoelen]
#leerdoelen(
  [Je kunt een relaisregeling vertalen naar Ladder Logic en functieblokken.],
  [Je kunt pompafwisseling, timers, schakeltellers en vergrendelingen testen.],
  [Je kunt schakelvertraging meten en bepalen wat een storingmelding over de installatie bewijst.],
)
#veiligheid[
  + Gebruik alleen een simulator of een vrijgegeven laagspanningsopstelling met fysieke stop en passieve overloop. Houd de pompvoeding uit tijdens programmeren en bedraden.
  + Test alle foutinjecties, herstarts en korte pulsen in de simulator of met indicatielasten en afgekoppelde pompen. Forceer daarbij geen uitgang op een aangesloten installatie.
  + Schakel alleen naar nat bedrijf nadat de begeleider bedrading, herstartgedrag en stroomgrenzen heeft gecontroleerd.
]
#pagebreak(weak: true)

= Introductie
Een PLC zet sensorsignalen om in commando's voor de pompen. Je vertaalt eerst de elektromechanische regeling en gebruikt daarna hetzelfde proces om de invloed van cyclisch rekenen en extra diagnose te onderzoeken.

#voorbereiding[
  + Teken één relaistrap voor $E$, $L_1$, $H_1$ en $u_1$. Vertaal de serie- en parallelcontacten naar een rung en een functieblokdiagram.
  + Schets een ingangspuls korter dan één scan. Laat met twee verschillende starttijdstippen zien wanneer de PLC de puls kan missen.
  + Schrijf drie testreeksen met beginstand, sensorsignalen, vrijgave en verwachte commando's. Neem een herstart bij hoog niveau op.
]

= Theorie
== Van relaisschema naar PLC-programma
De PLC leest digitale ingangen als bits. Gebruik dezelfde betekenis als in het relaispracticum: $L_i$ en $H_i$ zijn waar als de onderste en bovenste vlotter van trap $i$ nat zijn. $E$ is vrijgave en $u_i$ is het commando naar fysieke pomp $i$. Een uitgangsbit stuurt een interface. Daarmee is nog geen motorbeweging of stroming gemeten.

Een Ladder Logic-rung werkt met links en rechts twee rails. Seriecontacten voeren AND uit, parallelle takken OR. Het doorgestreepte contact test een onwaar bit. Zorg dat de logische bitwaarde al overeenkomt met de gemeten functie van het fysieke contact. Een fysieke NC-schakelaar en een negatie in Ladder Logic zijn afzonderlijke keuzes. In een Function Block Diagram (FBD) geven verbindingen de signaalstroom tussen functieblokken weer.

Noem de interne vraag van trap $i$ na scan $k$ gelijk aan $d_i[k]$. Neem $d_i[-1]=0$. Een setvoorwaarde $S_i=H_i$ vraagt inschakeling. De resetvoorwaarde $R_i=not E or not L_i$ moet voorrang hebben. Eerst wordt geheugen of set berekend, daarna wordt reset toegepast:
$ d_i[k]=(d_i[k-1] or H_i[k]) and not R_i[k]. $ <geheugen>
Bij directe toewijzing geldt $u_i=d_i$. De functie komt overeen met zelfhouding. Implementeer haar met één schrijver per geheugenbit of een resetdominant blok met dezelfde waarheidstabel.

#figure(ladder(), caption: [Ladder Logic voor één trap. De tak met $d_i$ leest de eerdere vraag vóór de spoel die dezelfde vraag schrijft.]) <ladder>
#figure(functieblokken(), caption: [Function Block Diagram voor dezelfde trap met een resetdominant geheugenblok.]) <fbd>

== Scancyclus en responstijd
Neem voor het meetmodel een vaste scantijd $T_s$ en één ingangsmeting per scan, op $t_k=k T_s$. De waarden blijven tijdens de berekening vast. Werk de uitgangen bij op $t_k+t_"u"$ met $0 <= t_"u" < T_s$. Voor een blijvende ingangswijziging wacht je tussen nul en bijna $T_s$ tot de eerstvolgende opname. Tel daar de verwerkingstijd tot de uitgang bij op:
$ t_"u" <= t_"reactie" < T_s+t_"u". $ <reactie>
Hierbij komen in echte hardware nog ingangfilters, I/O-verversing en schakeltijden van de interface. Controleer taakvolgorde en filters voor de gebruikte PLC. Een puls korter dan $T_s$ kan tussen twee opnames vallen.

#figure(scan(), caption: [Boven de ingangslijn staan de opnamemomenten. De korte puls wordt gemist. De blijvende flank bereikt de uitgang bij de eerstvolgende uitgangsupdate.]) <scan>

== Toestanden, timers en storingen
Met twee trappen onthoudt de besturing $(d_1,d_2)$ en bij afwisseling ook de pomp die vooroploopt. Bij normaal stijgen schakelt eerst trap 1 en daarna trap 2. Bij dalen schakelt trap 2 eerst af. Gebruik een TON-timer die begint bij een blijvende vraag en terugvalt zodra de voorwaarde wegvalt. Een schakelteller moet bij een stijgende flank één keer tellen, ook als het commando meerdere scans actief blijft.

#figure(plc-toestand(), caption: [Toestandsdiagram voor de normale cyclus. Bij verlies van vrijgave resetten alle vragen. Een vastgehouden foutlatch dwingt dezelfde uitstand af tot handmatige vrijgave.]) <plc-toestand>

#intermezzo([Wat weet de PLC bij een storing?], [
  Een natte bovenste vlotter met een droge lagere vlotter is een direct waarneembare inconsistentie als alle vlotters op dezelfde verticale meetlijn zitten. De combinatie zegt nog niets over welke vlotter of draad defect is. Een pompcommando dat te lang actief blijft zonder dat de onderste vlotter droog wordt, toont alleen uitblijvende niveauverandering op die grens. Denk aan een defecte pomp, te hoge toevoer, een geblokkeerde slang of een vastzittende vlotter. Voor directe bevestiging van stroming is een onafhankelijke terugmelding nodig.
])

= Opstelling
#figure(hydrauliek(), caption: [Hydraulische opstelling voor relais én PLC. Gebruik dezelfde vlottervolgorde en pompbenaming.])
Voor simulatie speel je een reeks gemeten of zelf opgestelde vlotterstanden af. Je kunt ook per tijdstap $Delta t$ het niveau verhogen met $Delta t (q_"in"-u_1 q_1-u_2 q_2)/A$. Neem $Delta t$ kleiner dan de scantijd als je de fase tussen vlotterflank en scan wilt variëren. Gebruik equivalente eenheden en dezelfde drempels als bij de relaisproef. Geef per proef aan of $h$ gesimuleerd of gemeten is.

= Practicum
Plan 55 min voor opdrachten 0–2, 70 min voor 3–4, 75 min voor 5–6 en 60 min voor 7–8 en verwerking. Opdrachten 0–8 zijn verplicht.

#opdracht(title: [Opdracht 0: controleer de I/O])[
  + Maak een symbolische I/O-lijst en koppel die aan de simulator of hardware. Verifieer droog/nat en vrijgave met afgeschakelde pompvoeding.
  + Controleer dat beide uitgangen uit zijn bij opstarten en dat een aparte handmatige vrijgave nodig is. Controleer ook het gedrag wanneer de vrijgave-ingang bij opstarten al actief is.
]
#opdracht(title: [Opdracht 1: vertaal relaiscontacten])[
  + Programmeer met Ladder Logic AND, OR en NOT. Doorloop alle ingangscombinaties en vergelijk met de waarheidstabel van de relaisproef.
  + Teken @ladder over met jouw signaalnamen en zet dezelfde functies om naar FBD. Verifieer het gedrag van één trap in beide weergaven.
]
#opdracht(title: [Opdracht 2: programmeer zelfhouding])[
  + Implementeer @geheugen. Test set, vrijgaveverlies, terugkeer tussen de drempels en gelijktijdige set en reset.
]
#block(breakable: false, opdracht(title: [Opdracht 3: regel het waterniveau])[
  + Programmeer beide trappen met vaste pomptoewijzing. Test achtereenvolgens alle vijf van onder naar boven oplopende vlotterstanden en speel ze in omgekeerde volgorde af.
  + Vergelijk de overgangsvolgorde met de relaisproef. Herhaal bij twee toevoeren, of gebruik voor één daarvan het simulatiemodel.
])
#opdracht(title: [Opdracht 4: voeg tijdmeting en schakeltellers toe])[
  + Registreer looptijd met een timer op elke trapvraag. Test de verstreken tijd met een bekende reeks. Tel de stijgende flanken van ieder fysiek pompcommando afzonderlijk.
]
#opdracht(title: [Opdracht 5: wissel de pompen af])[
  + Wijs de eerste trap om beurten aan pomp 1 en 2 toe. Houd de toewijzing vast gedurende een cyclus. Geef de andere pomp de tweede trap. Draai de toewijzing pas om na een normale cyclus waarin beide vragen terugvallen.
  + Test twee voltooide cycli met alleen de eerste trap en twee met beide trappen. Gebruik voor de laatste test een gesimuleerde reeks waarin eerst alle vlotters nat worden en daarna alle vlotters weer droog worden. Vergelijk het aantal starts en het niveauverloop met vaste toewijzing. Beoordeel of beide pompen geschikt zijn als eerste pomp.
]
#opdracht(title: [Opdracht 6: voeg storingsdetectie toe])[
  + Vergrendel beide uitgangen bij een ongeldige vlottercombinatie. Programmeer daarnaast een timeout die meldt dat een verwachte overgang uitblijft. Test de timeout bij een regime waarin de geopende pompcombinatie voldoende netto afvoer heeft. Kies de grens op basis van worst-case schakeltijd plus meetmarge.
  + Leg vast welke melding zorgt voor uitschakeling en hoe terugstellen werkt. Test handmatige reset alleen bij een geldige ingangstoestand. Test een tegenstrijdige vlotterstand, een uitblijvende niveauovergang, spanningsverlies en herstart.
]
#opdracht(title: [Opdracht 7: meet het effect van scantijd])[
  + Registreer ingangsflank, taakperiode en uitgangsflank voor minstens tien gebeurtenissen met verschillende fasen binnen een scan. Als de simulator alleen scannummers toont, gebruik dan bestuurbare ingangsflanken in een fijnere simulatietijdstap en vermeld de resolutie.
  + Test pulsen van ongeveer $0.5 T_s$ en $1.5 T_s$ met verschillende fasen. Zet de gebeurtenissen in een timingdiagram en vergelijk de vertragingen met @reactie.
]
#block(breakable: false, afronding(title: [Opdracht 8: modelvalidatie en reflectie])[
  + Vergelijk drempels, schakeltijden, starttellingen en herstartgedrag met de relaisbesturing onder dezelfde randvoorwaarden.
  + Welke storing is rechtstreeks zichtbaar in je gegevens? Welke oorzaken passen allemaal bij een timeout?
  + Lever Ladder Logic, FBD, toestandsdiagram, I/O-lijst, testlog en timingdiagram in. Licht minstens één verschil met de relaisproef kwantitatief toe.
])
#opdracht(title: [Verdieping: automatische overname])[
  Ontwerp in de simulator overname door de reservepomp met onafhankelijke stromingsterugmelding. Test geslaagde overname en een gemeenschappelijke voedingsstoring. Noteer wanneer een operator nodig is.
]

= Appendix — Materialen en I/O
#table(columns: (1fr, 2fr),
  table.header([Signaal of onderdeel], [Aansluiting of functie]),
  [$L_1,H_1,L_2,H_2$], [Digitale ingangen van de vier vlotters of gesimuleerde bits. Controleer type ingang, gemeenschappelijke aansluiting en inwendige filtering.],
  [$E$], [Vrijgaveketen met fysieke stop bij echt bedrijf. Aparte momentknop voor start of bevestiging na een herstart.],
  [$u_1,u_2$], [Digitale uitgangen naar indicatielasten of geschikte actuatorinterfaces en beveiligde laagspanningspompen. Controleer uitgangstype, motorstroom en onderdrukking.],
  [PLC of simulator], [Twee digitale uitgangen, vier processensoringangen plus bediening, cyclische taak, timers, counters en mogelijkheid om gebeurtenissen te registreren.],
  [Natte opstelling], [Reservoirs, slangen, passieve overloop, lekbak en stroombegrensde laagspanningsvoedingen volgens het relaispracticum.],
)
Vraag de begeleider om de klemnummers en de taakinstellingen. Stel pompvragen en vrijgave standaard niet-retentief in, controleer de werkelijke toestand van de uitgangen bij STOP en spanningsverlies, en maak spanningsherstel zonder nieuwe vrijgave reproduceerbaar.

Als voorbeeld van een concrete invoer- en uitvoervolgorde kun je § 6.1.1 raadplegen in de #link("https://support.industry.siemens.com/cs/attachments/109978364/S7-200_SMART_system_manual_en-US.pdf")[Siemens S7-200 SMART System Manual].
