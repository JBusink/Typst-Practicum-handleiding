#import "../../styl.typ": *
#import "Figuren_Meet_en_Regeltechniek.typ": hydrauliek, relais, toestand, niveau
#show: stijl.with(titel: "Waterniveauregeling met relais", kop: "Technische Natuurkunde — Meet- en Regeltechniek")
#show: vergelijking_refs
#set math.equation(numbering: "(1)")

#praktikumtitle[Elektromechanische besturing \ en waterniveauregeling]
#heading(numbering: none)[Leerdoelen]
#leerdoelen(
  [Je kunt relaiscontacten gebruiken om combinatorische logica en geheugen te bouwen.],
  [Je kunt een waterniveau met twee schakelgrenzen regelen en de schakeltijden voorspellen.],
  [Je kunt een tweede pomp toevoegen en het gedrag bij storingen experimenteel beoordelen.],
)
#veiligheid[
  + Gebruik uitsluitend door de begeleider vrijgegeven, stroombegrensde laagspanningsvoedingen. Schakel ze uit vóór je bedrading of slangen wijzigt.
  + Zet reservoirs in een lekbak en houd aansluitingen droog. Bevestig de slangen en controleer de overloop en het minimale pompniveau vóór de natte proef.
  + Test gewijzigde logica en alle storingen met indicatielasten en afgekoppelde pompen. De begeleider geeft de natte opstelling vrij.
]
#pagebreak(weak: true)

= Introductie
Een tank ontvangt een constante toevoer. Een pomp voert water af zodra het niveau te hoog wordt. Met één schakelgrens kunnen golven rond de vlotter de pomp snel laten schakelen. Je bouwt een regeling met twee schakelgrenzen en onderzoekt hoe het relais de laatste schakelbeslissing bewaart. Daarna voeg je een tweede pomp toe voor extra afvoercapaciteit.

#voorbereiding[
  + Teken serie- en parallelverbindingen voor AND en OR. Schrijf XOR als combinatie van AND, OR en NOT.
  + Schets het niveau en het pompcommando over twee perioden. Wat verwacht je als de afstand tussen de vlotters verdubbelt?
  + Maak een meetplan met kolommen voor tijd, niveau, vlotterstanden en pompcommando's. Kies een tijdresolutie op basis van je verwachte kortste schakelduur.
]

= Theorie
== Relais en logica
Door stroom in de spoel ontstaat een magneetveld dat het anker aantrekt. Een veer brengt het anker terug als de spoelstroom wegvalt. Een maakcontact (NO) is in rust open. Een verbreekcontact (NC) is in rust dicht. Gebruik de contacten in de stuurkring om de spoel te besturen en een afzonderlijk, voldoende belastbaar contact in de pompkring om de motorstroom te schakelen. Bij het afschakelen van een DC-spoel beschermt geschikte spoelonderdrukking de schakelaar. Deze kan de afvaltijd beïnvloeden.

Seriecontacten geleiden pas als beide gesloten zijn. Parallelcontacten geleiden al als minstens één gesloten is. Een NC-contact realiseert de negatie van de spoeltoestand. XOR geleidt bij precies één actieve ingang. Maak daarvoor twee parallelle takken, elk met één directe en één geïnverteerde ingang.

#figure(table(columns: 6, align: center,
  table.header([$a$], [$b$], [AND], [OR], [NOT $a$], [XOR]),
  [0], [0], [0], [0], [1], [0],
  [0], [1], [0], [1], [1], [1],
  [1], [0], [0], [1], [0], [1],
  [1], [1], [1], [1], [0], [0],
), caption: [Waarheidstabel voor twee ingangen.])

== Zelfhouding en hysterese
Voor pomp $i$ betekent $L_i=1$ dat de onderste vlotter nat is en $H_i=1$ dat de bovenste nat is. $E$ betekent dat de stuurkring is vrijgegeven. $u_i=1$ is het pompcommando. Plaats het NO-hulpcontact parallel aan het hoge vlottercontact. Zodra het relais aantrekt, overbrugt dit hulpcontact de hoge vlotter. De onderste vlotter blijft in serie en onderbreekt beide paden bij laag niveau. De stand na een verandering wordt dan
$ u_i^+ = E and L_i and (H_i or u_i). $ <zelfhouding>

#figure(relais(), caption: [Stuurkring van K₁ en afzonderlijke vermogenstak voor pomp 1. Herhaal beide takken voor K₂ en pomp 2.]) <relaisschema>
#figure(toestand(), caption: [Toestandsdiagram voor één trap. Bij overige ingangen blijft de toestand behouden.]) <toestand>

De twee drempels liggen op $h_(i,L)$ en $h_(i,H)$. Tussen beide drempels hangt $u_i$ af van de vorige toestand. De serievoorwaarde $E and L_i$ is een interlock die voorrang heeft op de startvraag. Bij twee pompen is gelijktijdig afvoeren toegestaan. De tweede trap schakelt bij hogere niveaus in en uit. Een tweede pomp geeft alleen extra beschikbaarheid zolang voldoende afvoercapaciteit en onafhankelijke voorzieningen beschikbaar zijn. Beide pompen kunnen bijvoorbeeld tegelijk uitvallen door verlies van de gedeelde voeding.

== Van volumebalans naar schakeltijd
Neem een tank met constante doorsnede $A$ en constante vloeistofdichtheid $rho$. Dan geldt $V=A h$ en $m=rho V$. In een tijd $dif t$ verandert de massa met dichtheid maal het netto debiet maal $dif t$. Deel door $rho dif t$:
$ A (dif h)/(dif t) = q_"in" - u_1 q_1 - u_2 q_2. $ <balans>
Gebruik $h$ in m, $A$ in m², $q$ in m³/s en $t$ in s. Bij ongeveer constante debieten is de helling per schakeltoestand constant. Voor één pomp met $q_1>q_"in">0$ volgt uit tijd = hoogteverschil gedeeld door de absolute helling:
$ t_"uit" = (A Delta h)/q_"in", quad t_"aan" = (A Delta h)/(q_1-q_"in"). $ <tijden>
Hierin is $Delta h=h_(1,H)-h_(1,L)$. Bepaal hiermee $T=t_"uit"+t_"aan"$, schakelfrequentie $1/T$ en duty cycle $D=t_"aan"/T$.

#figure(niveau(), caption: [Ideaal model voor één pomp bij twee verschillende hysterese-afstanden. De hellingen blijven gelijk.]) <niveau>

= Opstelling
#figure(hydrauliek(), caption: [Het werkreservoir ontvangt toevoer uit een voorraadbak. De pompen voeren water uit het werkreservoir terug naar de voorraadbak. De passieve overloop vormt een aparte retourweg.]) <hydrauliek>
Bevestig de vlotters in de volgorde $h_(1,L)<h_(1,H)<h_(2,L)<h_(2,H)$. Plaats de overloop boven de hoogste vlotter en alle stopdrempels boven het minimale bedrijfsniveau van de pompen. Gebruik een aparte regelbare zwaartekrachttoevoer of een reeds aanwezige, zelfstandig gevoede toevoer. Registreer $h$ met een schaal en video of met een afzonderlijke gekalibreerde sensor.

= Practicum
Reserveer 45 min voor opdrachten 0–1, 45 min voor 2–3, 80 min voor 4–5 en 90 min voor 6–8 en verwerking. Opdrachten 0–8 zijn verplicht.

#opdracht(title: [Opdracht 0: karakteriseer een relais])[
  + Identificeer spoel, COM, NO en NC spanningsloos met de multimeter. Bepaal de spoelweerstand.
  + Meet voor een vrijgegeven DC-relais driemaal aantrek- en afvalspanning door de spanning langzaam te verhogen en te verlagen binnen het toegestane bereik. Vergelijk de nominale spoelstroom met $U/R$.
]
#opdracht(title: [Opdracht 1: bouw logische schakelingen])[
  + Voorspel de waarheidstabel van iedere poort en bouw AND, OR, NOT en XOR met contacten. Gebruik twee relais als ingangen en een indicatielast als uitgang.
  + Controleer alle combinaties. Leg uit welke contactsets je voor XOR nodig hebt.
]
#opdracht(title: [Opdracht 2: bouw een zelfhouding])[
  + Gebruik een maakdrukknop als start en een verbreekdrukknop als stop. Test een korte startpuls, een korte stoppuls en start en stop tegelijk. Noteer telkens de toestand vóór en na de puls.
]
#opdracht(title: [Opdracht 3: regel één pomp])[
  + Vervang start en stop door de hoge en lage vlotter volgens @relaisschema. Beweeg de vlotters eerst met de hand. Test beide bewegingsrichtingen en de toestand na vrijgave midden in de hysteresezone.
  + Controleer de pompkring met een indicatielast voordat je water gebruikt.
]
#opdracht(title: [Opdracht 4: meet schakeltijden])[
  + Bepaal $A$ uit een bekende volumetoename en de bijbehorende stijging. Meet $q_"in"$ en $q_1$ bij representatieve opvoerhoogte via volume per tijd. Voorspel beide hellingen en tijden.
  + Registreer minstens drie cycli per vlotterafstand. Verplaats één vlotter spanningsloos en behoud voldoende afstand tot de overloop en de droogloopgrens. Registreer na de aanpassing de werkelijk gemeten drempels.
]
#opdracht(title: [Opdracht 5: voeg de tweede pomp toe])[
  + Herhaal de zelfhouding voor pomp 2 met de bovenste twee vlotters. Teken en controleer alle bereikbare overgangen; beschrijf wat verandert als de toevoer groter is dan het debiet van pomp 1.
  + Gebruik een vrijgegeven toevoer waarbij $q_1 < q_"in" < q_1+q_2$, als de installatie dit toelaat. Meet ook $q_2$ en registreer minstens één cyclus van de tweede trap. Vergelijk beide gemeten niveauhellingen met @balans. Boots de overgang naar de tweede trap met indicatielasten na als die toevoerconditie niet haalbaar is.
]
#opdracht(title: [Opdracht 6: onderzoek storingen])[
  + Onderbreek spanningsloos telkens één vlotterverbinding of simuleer een vast contact met een testschakelaar. Test pompuitval door de last bij uitgeschakelde voeding los te nemen. Onderbreek ook de stuurvrijgave.
  + Noteer per proef welk commando, welke last en welk effect op $h$ je verwacht. Controleer met indicatielasten. Test ook herinschakeling bij een nagebootst hoog niveau. Herstel de normale bedrading vóór een volgende natte proef.
]
#opdracht(title: [Opdracht 7: valideer je model])[
  + Zet gemeten $h(t)$, voorspeld $h(t)$ en de schakelgebeurtenissen op dezelfde tijdas. Gebruik de onafhankelijk gemeten debieten voor de voorspelling en fit de hellingen per fase apart aan de data.
  + Vergelijk $T$, $D$ en $1/T$ bij beide afstanden met @tijden. Rapporteer spreiding en afleesonzekerheid. Leg uit of een afwijking past bij vlotterspeling, veranderende opvoerhoogte of reactietijd.
]
#block(breakable: false, afronding(title: [Opdracht 8: reflectie])[
  + Waarom kan hetzelfde niveau bij stijgen en dalen een ander pompcommando geven?
  + Welke fout kan bij verlies van stuurspanning tot hoog niveau leiden? Welke fysieke voorziening beperkt dan de gevolgen?
  + Lever schema's, toestandsovergangen, ruwe data, grafieken en de storingstabel in je labjournaal in.
])
#opdracht(title: [Verdieping: onafhankelijke hoogmelding])[
  Ontwerp een extra, onafhankelijk hoogalarm. Teken welke fouten het alarm en de pompsturing gemeenschappelijk kunnen hebben en bedenk een spanningsloze of gesimuleerde test.
]

= Appendix — Materialen en aansluitingen
#table(columns: (1fr, 2fr),
  table.header([Materiaal], [Functie of aansluiting]),
  [2 DC-relais met hulpcontacten], [Spoel naar stuurkring. Per pomp één NO voor zelfhouding en één afzonderlijk NO met geschikte DC-motorclassificatie. Gebruik voor de logica twee wisselcontacten per ingang of elektrisch gelijkwaardige contactsets.],
  [4 vlotters], [Kies in gemonteerde stand contacten die sluiten bij nat worden. Meet dit met de multimeter. Noteer stijgende en dalende schakelhoogten.],
  [2 laagspanningspompen], [Elke pomp via een beveiligde vermogenstak en een daarvoor geschikt NO-contact. Controleer aanloopstroom, onderdrukking en toegestaan bedrijfsniveau.],
  [Voeding, zekeringen en stop], [Stroombegrenzing en passende takbeveiliging. Zorg dat de fysieke stop de pompen spanningsloos maakt en de vrijgave $E$ wegneemt.],
  [Reservoirs, slangen en lekbak], [Regelbare toevoer, veilige passieve overloop, schaal en vaste slangbevestiging.],
  [Multimeter en tijdregistratie], [Optioneel een gekalibreerde continue niveausensor met eigen meetvoeding.],
)
De begeleider vult per opstelling nominale spanning, klemnummers, contact- en pompclassificaties en de veilige grenzen in. Een onderbroken stuurkring laat werkende relais afvallen. Een gelast vermogenscontact vereist onderbreking van de pompvoeding.
