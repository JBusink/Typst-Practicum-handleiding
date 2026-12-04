#import "../../styl.typ": *
#show: stijl.with(titel: "Docent — Analoge elektronica", kop: "Technische Natuurkunde — Meet- en Regeltechniek")
#praktikumtitle[Docentuitwerking — Analoge elektronica]

= Voorbereiding en vrijgave
Plan 260 min. Leg werkelijke opamp- en comparatortypen, pinout, voedingsrails, ontkoppeling en geschikte ingangs- en uitgangsbereiken per station vast. Kies een symmetrische voeding of een voldoende laagohmig gebufferd referentiepunt. Controleer de aarde van generator en oscilloscoop. Test de comparator met de juiste uitgangsbelasting en zo nodig een pull-up. Controleer de praktische differentiator op ongewenste oscillatie voordat studenten hem meten. De waarden hieronder zijn rekenvoorbeelden bij de nominale weerstanden en condensatoren uit de studentenappendix.

= Uitwerkingen
== Opdrachten 1–3
Voor de inverter is $G=-20/10=-2$ en draait de fase bij lage frequentie 180°. Voor de niet-inverter is $G=1+20/10=3$ en is de fase bij lage frequentie ongeveer nul. De clippingdrempels volgen per polariteit door de gemeten uitgangsgrens door de getekende versterking te delen. Leg ook de werkelijke uitgangsbelasting vast.

De comparator schakelt bij ongeveer $v_"d"$. Een verschil tussen de schakeldrempels kan voortkomen uit ingebouwde hysterese en uit flankdetectie met een eindige vertraging. Herhaal met lagere ingangssnelheid. Voor de Schmitt-trigger is $beta=1/11$. Bij voorbeeldwaarden $v_"OH"=4$ V, $v_"OL"=-4$ V en $v_"d"=0$ V verwacht je ongeveer $+0.364$ V bij stijgen en $-0.364$ V bij dalen. De hysterese is 0,727 V. Met $k=20$ V/m en $b=-1$ V zijn de niveaudrempels 0,0682 m en 0,0318 m. Laag comparatorniveau correspondeert met actieve pomp. Beide technologieën hebben twee drempels en geheugen binnen de band. De relaisvrijgave en motorinterface zijn aparte functies.

== Opdrachten 4–5
Voor 10 kΩ en 100 nF geldt $tau=1.00$ ms en $f_c=159$ Hz. Bij $t=tau$ is de stap 63,2 procent afgelegd. Gebruik bijvoorbeeld een blokgolf van 50 Hz om beide plateaus te zien. Het filter bereikt een lage-frequentiewinst van ongeveer 1.
#table(columns: 4, align: center,
  table.header([$f/f_c$], [$abs(H)$], [Amplitude (dB)], [Fase (°)]),
  [0,1], [0,995], [−0,04], [−5,7],
  [0,3], [0,958], [−0,37], [−16,7],
  [1], [0,707], [−3,01], [−45,0],
  [3], [0,316], [−10,0], [−71,6],
  [10], [0,0995], [−20,0], [−84,3],
)
Vergelijk $tau$ uit de tijdmeting met $1/(2 pi f_c)$ uit de frequentiemeting. Een verschil kan volgen uit bronweerstand, probe-belasting, condensatortolerantie of meetresolutie. Gebruik door de studenten gemeten ingangs- en uitgangsspanning bij de amplitudeverhouding.

== Opdrachten 6–7
De integrator heeft een DC-versterking van $-10$ en een hoekfrequentie van 15,9 Hz. Met een blokgolf van 200 Hz en 0,10 V piek verwacht je hellingen van ongeveer $plus.minus 100$ V/s en ongeveer 0,25 V piek-piek driehoekspanning. Bij lagere frequentie worden segmenten exponentieel en nadert de uitgang bij lange halve perioden de DC-oplossing. Uitgangsoffset kan de beschikbare marge verkleinen.

De differentiator heeft hier twee gelijke hoeken rond 1,59 kHz. Een driehoek met 0,20 V piek bij 100 Hz heeft hellingen van $plus.minus 80$ V/s. Dan zijn de uitgangsniveaus ongeveer $minus.plus 0.080$ V. Rond de flanken geven de twee begrenzingen een eindige overgangstijd. Bij sinussen laag in het werkgebied verdubbelt de versterkingsmodulus ongeveer als de frequentie verdubbelt. Rond en boven de hoek voorspelt de volledige overdracht steeds meer afwijking van het ideale gedrag. Vergelijk ruis met dezelfde scoopbandbreedte, probes en referentie.

== Opdracht 8 en verdieping
Meet de uitgangsoffset met de ingang actief aan de referentie. Bij een versterker met beperkte gain-bandwidth-product daalt de kleine-signaalversterking met frequentie. Bij hoog uitgangsniveau kan daarnaast de maximale helling begrenzen en de sinus meer driehoekig worden. Een sinus vraagt minimaal $2 pi f V_"p"$ als maximale uitgangshelling. Verkleinen van de amplitude verschuift deze snelheidsgrens. Voedingsclipping geeft afgeplatte toppen. Bij de verschilversterker levert een exacte weerstandsverhouding nul uitgang voor gelijke ingangen. Een mismatch geeft een residu dat toeneemt met de gemeenschappelijke ingang. Laat studenten dit residu vergelijken met offset bij nul ingang.
