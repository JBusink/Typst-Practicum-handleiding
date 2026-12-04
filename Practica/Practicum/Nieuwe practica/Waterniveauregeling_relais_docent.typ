#import "../../styl.typ": *
#show: stijl.with(titel: "Docent — Waterniveauregeling met relais", kop: "Technische Natuurkunde — Meet- en Regeltechniek")
#praktikumtitle[Docentuitwerking \ Waterniveauregeling met relais]

= Voorbereiding en vrijgave
Plan 260 min. Monteer de verstelbare vlotters en zorg voor een gekalibreerde schaal, opvangbak en overloop die de maximale toevoer passief kan afvoeren. Meet de effectieve pompcapaciteit onder werkelijke opvoerhoogte. Richt één toevoerstand in met $0<q_"in"<q_1$ en zo mogelijk een tweede met $q_1<q_"in"<q_1+q_2$. Houd voor elke toestand voldoende inlaatniveau boven de droogloopgrens. Gebruik indicatielasten voor foutproeven en als tweede-trapdemonstratie wanneer de toevoer te klein is. Controleer DC-classificaties, spoelonderdrukking, contactsets en dat de fysieke stop de pompvoeding afschakelt. Noteer klemnummers op de werkplek.

= Uitwerkingen
== Opdrachten 0–3
Bij nominale spoelspanning geeft $I approx U/R$ een eerste controle. Aantrekspanning ligt doorgaans boven afvalspanning. Vergelijk herhalingen en let op spoelopwarming en de gebruikte onderdrukking. Bij een overstap van een kale spoel naar een spoel met vrijloopdiode kan de afvaltijd toenemen.

AND is NO–NO in serie. OR is twee NO-contacten parallel. NOT sluit via het NC-contact. XOR gebruikt de twee parallelle takken $a and not b$ en $not a and b$. De uitgangsvolgorden voor $a b=00,01,10,11$ zijn respectievelijk 0001, 0111, 1100 en 0110. XOR vraagt per relais één NO en één NC die in onafhankelijke takken bedraad kunnen worden.

Bij zelfhouding ligt het NO-hulpcontact parallel aan start en de stop in serie met beide. Een startpuls met gesloten stop zet het geheugen. Loslaten van start houdt het relais aangetrokken. Stop onderbreekt beide paden en wint bij gelijktijdige bediening. Bij normale vlotterwerking is voor $(L,H)=(0,0)$ de volgende stand 0, voor $(1,0)$ de vorige stand en voor $(1,1)$ de volgende stand 1. Ook bij $(0,1)$ wint stop. Verlies van $E$ reset altijd. Bij herstel van $E$ trekt de standaard relaisschakeling opnieuw aan als beide vlotters nat zijn. Test dit uitsluitend met indicatielasten. Laat de werkelijke installatie pas opnieuw vrij nadat handmatige bediening van de voedingsvrijgave is gecontroleerd.

== Opdrachten 4–5 en 7
Voorbeeldwaarden ter controle van berekeningen: $A=0.020$ m², $q_"in"=1.0 dot 10^(-5)$ m³/s en $q_1=3.0 dot 10^(-5)$ m³/s. De uit-helling is $+5.0 dot 10^(-4)$ m/s en de aan-helling $-1.0 dot 10^(-3)$ m/s. Met $Delta h=0.030$ m volgt 60 s uit, 30 s aan, $T=90$ s, $f=0.0111$ Hz en $D=1/3$. Bij $Delta h=0.060$ m worden beide tijden tweemaal zo lang en halveert de frequentie. De duty cycle blijft in het constant-debietmodel gelijk.

Voor twee trappen met $q_1<q_"in"<q_1+q_2$ stijgt $h$ zowel bij $(0,0)$ als $(1,0)$ en daalt het bij $(1,1)$. Na de eerste opstart blijft pomp 1 in dit regime aan. Pomp 2 schakelt tussen haar eigen grenzen. Gebruik voor haar cyclustijden $q_"in"-q_1$ en $q_1+q_2-q_"in"$ als netto debieten. Bij lagere toevoer kan pomp 1 de tweede trap uitgeschakeld houden. Een systematische afwijking van de voorspelde aan-helling kan bijvoorbeeld wijzen op debietvariatie met het niveau. Controleer dat studenten de debieten onafhankelijk bepalen en pas daarna een helling uit de curve fitten. Vergelijk per fase en bepaal spreiding uit herhaalde cycli.

== Opdrachten 6 en 8
#table(columns: (1fr, 2fr),
  table.header([Simulatie], [Verwachte waarneming en gevolg]),
  [H hoog blijft open], [Een uitgeschakelde trap start niet. Het niveau zou blijven stijgen als geen andere afvoer voldoende is.],
  [H blijft dicht], [De trap start bij het nat worden van L. De bedoelde hysterese verdwijnt.],
  [L blijft open], [De trap blijft uit. Een hoog H-signaal geeft geen commando.],
  [L blijft dicht], [Na set kan de trap aan blijven onder het minimumniveau. Stop en test alleen met indicatielast.],
  [Last afgekoppeld], [Relais kan nog schakelen. Uit het commando volgt geen bewijs van debiet.],
  [Stuurvrijgave weg], [Bij werkende contacten vallen beide relais af. De toevoer kan doorgaan en de passieve overloop moet dit opvangen.],
)
De reflectie moet het verschil tussen relaisgeheugen, onafhankelijke beveiliging en redundantie benoemen. Bij de verdieping past een afzonderlijke hoogvlotter en een onafhankelijke meldketen. Een gedeelde voeding of kabelroute blijft een gemeenschappelijke foutbron.
