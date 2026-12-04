#import "../../styl.typ": *
#import "Figuren_Meet_en_Regeltechniek.typ": analoog, schmitt-schema
#show: stijl.with(titel: "Analoge elektronica", kop: "Technische Natuurkunde — Meet- en Regeltechniek")
#show: vergelijking_refs
#set math.equation(numbering: "(1)")

#praktikumtitle[Analoge elektronica \ en hardwarematige regeltechniek]
#heading(numbering: none)[Leerdoelen]
#leerdoelen(
  [Je kunt versterking en schakeldrempels afleiden en meten.],
  [Je kunt het tijd- en frequentiegedrag van een RC-circuit met hetzelfde model verklaren.],
  [Je kunt een analoge integrator en differentiator bouwen en hun bruikbare frequentiegebied bepalen.],
)
#veiligheid[
  + Gebruik een goedgekeurde laagspanningsvoeding met stroombegrenzing. Schakel uit voordat je ombouwt.
  + Verbind generator en oscilloscoop uitsluitend met het afgesproken gemeenschappelijke referentiepunt. Controleer vooraf of hun massa's via aarde verbonden zijn.
  + Controleer voedingspolariteit, ingangsspanningen en uitstuurbereik. Laat een eventuele actuator via een vrijgegeven interface werken.
]
#pagebreak(weak: true)

= Introductie
Een sensor levert een elektrisch signaal. Je bouwt schakelingen die dat signaal versterken, filteren en vergelijken met een grens. Met positieve terugkoppeling maak je vervolgens dezelfde aan-uitbeslissing als de zelfhoudschakeling van het waterniveaupracticum. Gebruik een functiegenerator als herhaalbare vervanging van een niveausensor.

#voorbereiding[
  + Bereken voor elke schakeling de verwachte versterking, drempels of tijdconstante met de afleidingen hieronder. Gebruik de aangeleverde componentwaarden of kies de voorbeeldwaarden uit de appendix.
  + Schets de uitgang voor een driehoek op een Schmitt-trigger, een blokgolf op een RC-filter en een blokgolf op een integrator. Welke ingang gebruik je voor een differentiator?
  + Schets een meettabel met voorspelde en gemeten amplitude, vertraging, fase en onzekerheid.
]

= Theorie
De notatie $v$ duidt een spanning ten opzichte van $V_"ref"$ aan. Bij een symmetrische voeding kan $V_"ref"$ de gemeenschappelijke massa zijn. Bij een enkele voeding kies je een gebufferd werkpunt binnen het gemeenschappelijke ingangsbereik. Sluit de geaarde instrumentmassa's aan op de afgesproken massa en geef het generatorsignaal zo nodig een offset.

== Versterken met negatieve terugkoppeling
Voor een opamp geldt in het lineaire gebied $v_"o"=A_"ol"(v_+-v_-)$. Door de grote openlusversterking en negatieve terugkoppeling geldt ongeveer $v_+=v_-$ zolang de uitgang binnen zijn grenzen blijft. De ingangen trekken in het ideale geval geen stroom.

Bij de inverterende schakeling is $v_+=0$. De stroom $v_"in"/R_"in"$ loopt daarom door de terugkoppelweerstand $R_"f"$ naar de uitgang. Met $v_-=0$ is die stroom $-v_"o"/R_"f"$. In de niet-inverterende schakeling vormt de terugkoppeling een spanningsdeler en geldt $v_-=v_"o" R_"g"/(R_"g"+R_"f")=v_"in"$:
$ G_"inv"=-R_"f"/R_"in", quad G_"niet-inv"=1+R_"f"/R_"g". $ <winsten>

Voer bij de inverterende topologie $v_1$ via $R_1$ in en voed de plus-ingang met $v_2 R_4/(R_3+R_4)$. Met knooppuntbalans bij de min-ingang volgt $v_"o"=(1+R_"f"/R_1)v_+-(R_"f"/R_1)v_1$. Kies $R_4/R_3=R_"f"/R_1$ en zo ontstaat de verschilversterker $v_"o"=(R_"f"/R_1)(v_2-v_1)$. Weerstandsafwijkingen beperken de onderdrukking van een gemeenschappelijk ingangssignaal.

== Vergelijken met positieve terugkoppeling
Bij een comparator bepaalt het teken van $v_+-v_-$ of de uitgang naar $v_"OH"$ of $v_"OL"$ gaat. De eenvoudige inverterende comparator heeft $v_+=v_"d"$ en schakelt bij $v_"in"=v_"d"$. Geef bij een Schmitt-trigger een deel van de uitgang terug aan de plus-ingang. Verbind deze via $R_"b"$ met $v_"d"$ en via $R_"p"$ met de uitgang. De som van beide weerstandsstromen is nul. Los de knooppuntvergelijking op:
$ beta=R_"b"/(R_"p"+R_"b"), quad v_"drempel"=(1-beta)v_"d"+beta v_"o". $ <schmitt>
Bij stijgende invoer start de uitgang hoog en geldt de hoge drempel. Bij dalende invoer start hij laag en geldt de lage drempel. Het verschil is $beta(v_"OH"-v_"OL")$. Gebruik de gemeten uitgangsniveaus onder belasting. Bij een open-drainuitgang is een passende pull-up nodig en kan de deler het hoge uitgangsniveau belasten.

#figure(schmitt-schema(), caption: [Inverterende Schmitt-trigger met positieve terugkoppeling. Sluit voor de gewone comparator de plus-ingang rechtstreeks op de drempelreferentie aan.])

#intermezzo([Dezelfde regeling met andere componenten], [
  Stel $v_"in"=k h+b$ met $k>0$. Inverteer de logische betekenis van de comparatoruitgang zodat laag overeenkomt met $u_1=1$. Dan start de pomp bij de bovenste drempel en stopt ze bij de onderste. De teruggekoppelde uitgangsspanning bepaalt binnen de band welke toestand bewaard blijft. In het relais houdt het hulpcontact diezelfde toestand vast. Gebruik $h=(v_"drempel"-b)/k$ om de drempels in meters te vergelijken.
])

== RC-laagdoorlaatfilter
Een weerstand voedt een condensator. De stroom door $R$ is $(v_"in"-v_C)/R$. Uit $Q=C v_C$ volgt $i=C "d"v_C\/"d"t$. Gelijkstellen geeft
$ R C (dif v_C)/(dif t)+v_C=v_"in". $ <rc>
Bij een ingangsstap naar $V$ daalt het verschil $v_C-V$ exponentieel, want zijn afgeleide is $-(v_C-V)/(R C)$. Daarmee volgt $v_C(t)=V+(v_C(0)-V) exp(-t/(R C))$ met $tau=R C$. Bij sinusvormige signalen wordt differentiëren vermenigvuldigen met $j omega$. Delen door de ingangsamplitude als complexe grootheid geeft
$ H(j omega)=1/(1+j omega R C). $ <overdracht>
Hieruit volgen $abs(H)=1/sqrt(1+(omega R C)^2)$ en $phi=-arctan(omega R C)$. Bij $omega R C=1$ is de amplitude $1/sqrt(2)$ van de laagfrequente waarde en de fase $-45 degree$. Met $omega=2 pi f$ volgt $f_c=1/(2 pi R C)$.

== Integreren en differentiëren
Schrijf voor de inverterende schakeling de knooppuntbalans als $v_"in"/Z_"in"=-v_"o"/Z_"f"$. Daardoor is $H=-Z_"f"/Z_"in"$. Met een condensator in de terugkoppeling volgt uit $v_"in"/R_"in"=-C_"f" dif v_"o"/dif t$ een integrator. Een parallelweerstand $R_"f"$ geeft een eindige DC-versterking. Met $Z_C=1/(j omega C)$ krijg je
$ H_"int"=-(R_"f"/R_"in")/(1+j omega R_"f" C_"f"). $ <integraal>
Ver boven $1/(2 pi R_"f" C_"f")$ reageert de uitgang bij benadering als de integraal met factor $-1/(R_"in" C_"f")$.

Met een condensator aan de ingang levert $C_"in" dif v_"in"/dif t=-v_"o"/R_"f"$ een differentiator. Voeg $R_"s"$ in serie met $C_"in"$ en $C_"f"$ parallel aan $R_"f"$ toe. Invullen van de beide impedanties geeft
$ H_"diff"=-(j omega R_"f" C_"in")/((1+j omega R_"s" C_"in")(1+j omega R_"f" C_"f")). $ <differentiaal>
Beneden beide hoekfrequenties geldt $v_"o" approx -R_"f" C_"in" dif v_"in"/dif t$. De extra onderdelen beperken versterking van hoogfrequente ruis en scherpe flanken. Echte opamps hebben ook offset, eindige bandbreedte en een maximale veranderingssnelheid van de uitgang.

= Opstelling
#figure(analoog(), caption: [Inverterende basisschakeling. Vervang de impedanties volgens de appendix. De plus-ingang ligt op de referentie.]) <schema>
Meet de werkelijke ingang en uitgang gelijktijdig met twee oscilloscoopkanalen. Meet de vergelijkerdrempels op het tijdstip van de uitgangsflank. Gebruik een lage meetbelasting, korte bedrading en voedingsontkoppeling bij de componenten.

= Practicum
Plan 55 min voor opdrachten 1–2, 60 min voor 3–4, 80 min voor 5–7 en 65 min voor 8 en verwerking. Opdrachten 1–8 zijn verplicht.

#opdracht(title: [Opdracht 1: inverterend en niet-inverterend versterken])[
  + Bereken de twee winsten met de gemeten weerstanden. Bouw beide schakelingen en meet bij lage frequentie voor drie kleine ingangs­amplituden de helling van $v_"o"$ tegen $v_"in"$ of bepaal de getekende versterking uit amplitude en fase.
  + Verhoog de amplitude stapsgewijs binnen het ingangsspecificatiebereik. Noteer de hoogste en laagste uitgangsspanning en bepaal vanaf welk ingangsniveau de sinus afplat.
]
#opdracht(title: [Opdracht 2: comparator])[
  + Zet de plus-ingang op een gemeten drempelspanning en bied op de min-ingang een langzame driehoek aan. Meet de ingangsspanning bij beide uitgangsflanken en vergelijk met de ingestelde drempel.
]
#block(breakable: false, opdracht(title: [Opdracht 3: Schmitt-trigger])[
  + Voeg positieve terugkoppeling toe. Voorspel beide drempels uit de uitgangsniveaus en weerstandswaarden. Meet vijf stijgende en vijf dalende schakelmomenten.
  + Zet beide uitgangstoestanden uit tegen $v_"in"$. Kies één niveau tussen de drempels en bereik dat vanaf beide kanten. Vertaal de gemeten schakeldrempels naar $h$ met een afgesproken $k$ en $b$.
])
#opdracht(title: [Opdracht 4: RC-staprespons])[
  + Gebruik een blokgolf met halve periode van ten minste $5 tau$. Meet de uitgang van het filter over één stijgende en één dalende stap.
  + Lees $tau$ af bij 63,2 procent van de totale stijging. Fit ook de exponentiële respons uit @rc. Vergelijk beide waarden met het product van de gemeten of gespecificeerde componentwaarden.
]
#opdracht(title: [Opdracht 5: amplitude- en faserespons])[
  + Meet een kleine sinus bij ongeveer $0.1 f_c$, $0.3 f_c$, $f_c$, $3 f_c$ en $10 f_c$. Bepaal $abs(H)=V_"o,pp"/V_"in,pp"$ en $phi=-360 degree f Delta t$ als de uitgang $Delta t$ achterloopt.
  + Teken amplitude in dB ($20 log_(10) abs(H)$) en fase in graden tegen logaritmische frequentie. Bepaal $f_c$ uit de amplitude en controleer de fase rond die frequentie.
]
#opdracht(title: [Opdracht 6: praktische integrator])[
  + Bouw @schema met $R_"f"$ parallel aan $C_"f"$. Kies een kleine, rond de referentie symmetrische blokgolf en begin een decade boven de berekende hoekfrequentie.
  + Meet de helling van het uitgangssignaal en vergelijk met $-v_"in"/(R_"in" C_"f")$. Verlaag de frequentie en verklaar de kromming of begrenzing van de uitgang.
]
#opdracht(title: [Opdracht 7: praktische differentiator])[
  + Gebruik een driehoek ruim onder beide hoekfrequenties. Voorspel de uitgangsniveaus uit de gemeten stijg- en daalsnelheid. Meet niveaus en overgangstijd.
  + Voer een kleine sinus op meerdere frequenties toe, ook rond de laagste hoekfrequentie. Vergelijk de gemeten versterking met @differentiaal. Vergelijk de uitgangsruis bij ingang op de referentie met die van een gewone inverter.
]
#block(breakable: false, afronding(title: [Opdracht 8: verwerking en reflectie])[
  + Vergelijk voorspellingen en metingen met onzekerheden. Meet de uitgangsoffset van de inverter bij ingang op de referentie en de versterking bij hogere frequentie met kleine signalen. Herhaal bij kleinere amplitude om bandbreedte en begrensde uitgangssnelheid te onderscheiden.
  + Verklaar een verschil in drempel, tijdconstante of winst met een componenttolerantie of een eigenschap van de gebruikte component. Welke meting kan die verklaring toetsen?
  + Lever meetinstellingen, schema's, grafieken en een vergelijking tussen Schmitt-trigger en zelfhoudschakeling in.
])
#opdracht(title: [Verdieping: verschilversterker])[
  Bouw de verschilversterker. Meet de differentiële versterking en de uitgang bij twee gelijke ingangen. Verklaar het effect van bewust aangebrachte weerstandsmismatch.
]

= Appendix — Materialen en aansluitingen
Gebruik een breadboard, opamp die stabiel is bij de gekozen geslotenlusversterking, geschikte comparator, weerstanden, potentiometer voor $v_"d"$, condensatoren, stroombegrensde voeding, oscilloscoop en functiegenerator. Controleer pinout, voeding, ingangsbereik, uitgangsswing, maximale uitgangsstroom en het type comparatoruitgang met de docent. Gebruik waar passend voedingsontkoppeling volgens het componentblad.
#table(columns: (1fr, 2fr),
  table.header([Schakeling], [Aansluiting en voorbeeldwaarden]),
  [Inverter], [$R_"in"=10$ kΩ van generator naar min, $R_"f"=20$ kΩ van uitgang naar min. Plus op referentie.],
  [Niet-inverter], [Generator op plus, $R_"f"=20$ kΩ naar min en $R_"g"=10$ kΩ van min naar referentie.],
  [Schmitt-trigger], [Generator op min, $R_"b"=10$ kΩ van plus naar drempelreferentie en $R_"p"=100$ kΩ van uitgang naar plus.],
  [RC-laagdoorlaat], [10 kΩ in serie met de ingang, 100 nF van uitgangsknoop naar referentie.],
  [Integrator], [$R_"in"=10$ kΩ, $R_"f"=100$ kΩ parallel aan $C_"f"=100$ nF.],
  [Differentiator], [$R_"s"=1$ kΩ in serie met $C_"in"=100$ nF, $R_"f"=10$ kΩ parallel aan $C_"f"=10$ nF.],
)
