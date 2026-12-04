#import "../../styl.typ": *
#show: stijl.with(titel: "Docent — Industriële besturing en PLC", kop: "Technische Natuurkunde — Meet- en Regeltechniek")
#praktikumtitle[Docentuitwerking — Industriële besturing en PLC]

= Voorbereiding en vrijgave
Plan 260 min. Leg een symbolische I/O-lijst, simulatiebestand of vrijgegeven werkstation klaar met referentieniveau, pompdebieten en geregistreerde relaisdata. Controleer digitale ingangsfilters, ingestelde taakperiode, gedrag bij STOP, uitvoering van Ladder Logic en FBD en de herstartinstellingen. Leg een methode klaar om ingangstijden onafhankelijk van de scans te registreren. Gebruik bij afgekoppelde pompen een indicatielast om ook fysieke uitgangsupdates te meten. Laat bij de wateropstelling de fysieke stop de pompvoeding onderbreken. Houd de passieve overloop beschikbaar.

= Uitwerkingen
== Opdrachten 0–3
Zorg bij initialisatie dat beide fysieke uitgangen uit zijn. Gebruik voor vrijgave een nieuw bedienmoment na initialisatie. Een al ingedrukte knop moet eerst los zijn geweest. Bij verlies van vrijgave resetten beide vragen. Herstel bij hoog niveau zonder nieuwe startbevestiging geeft geen pompuitgang. Met een geldige startbevestiging kunnen de hoge vlotters direct een nieuwe vraag geven.

Seriecontacten realiseren AND, twee parallelle contacten OR, en een negatief getest contact NOT. Voor geheugen is een mogelijke FBD-oplossing een resetdominant RS-blok met $S_i=H_i$ en $R_i=not (E and L_i)$. Met $(S,R)=(1,1)$ moet $d=0$ volgen. Verifieer die eigenschap in de gebruikte simulator. Schrijf vanaf verschillende netwerken geen tweede waarde naar hetzelfde vraagbit.

Neem sensorbits in volgorde $L_1,H_1,L_2,H_2$. Van 0000 naar 1000 blijft $(d_1,d_2)=00$. Bij 1100 en 1110 wordt het 10. Bij 1111 wordt het 11. Op de terugweg blijft het 11 bij 1110. Bij 1100 wordt het 10, bij 1000 blijft het 10, en bij 0000 gaat het naar 00. Snelle simultane overgangen kunnen in één scan een tussenstand overslaan.

== Opdrachten 4–6
Meet met TON op een actieve trapvraag. Sla de laatst gemeten looptijd op vóór de TON-reset als de gebruikte runtime die waarde bij uitval van de ingang direct wist. Tel voor iedere fysieke uitgang $u_i[k] and not u_i[k-1]$. Een vraag van vijf scans geeft één start, ook na toewijzing aan de andere pomp.

Gebruik een keuzevariabele die gedurende een actieve cyclus constant blijft. Bij keuze 1 stuur je $(u_1,u_2)=(d_1,d_2)$, bij keuze 2 stuur je $(u_1,u_2)=(d_2,d_1)$. Verander de keuze uitsluitend na een normale overgang van actief naar beide vragen uit, zonder stop of storing. In twee cycli met alleen trap 1 verwacht je één start per pomp. Wanneer in beide cycli ook trap 2 start, verwacht je twee starts per pomp. Verschillende debieten kunnen toch verschillende looptijden geven. Bij toevoer groter dan het debiet van de eerste pomp kan trap 1 continu actief blijven. In dat regime wisselt de toewijzing pas zodra beide vragen een keer normaal zijn gereset.

Log een ongeldige vlotterstand met de voorwaarde $(H_1 and not L_1) or (L_2 and not H_1) or (H_2 and not L_2)$. Tijdens normale metingen kan tijdelijk contactgedrag aanleiding zijn om een kort gefilterd signaal te gebruiken. Test de reactie op een aanhoudende fout. Vergrendel de uitgangen tot geldige stand én een bewuste reset. Geef daarna pas vrij met het startcommando. Behandel de timeout in deze lesopstelling als apart diagnosealarm. Bij een opstelling met doorlopende toevoer kan het stilzetten na een timeout het hoogwaterprobleem vergroten. Stel de timeout per geldige werkconditie boven de grootste voorspelde aflooptijd plus meetmarge. Voor $A=0.020$ m², $Delta h=0.030$ m en netto afvoer $2.0 dot 10^(-5)$ m³/s volgt 30 s plus marge. Een hangend of geopend vlottercontact kan een geldige bitcombinatie opleveren en daardoor alleen indirect blijken. Een commando of een timeout meet geen werkelijke stroming.

== Opdrachten 7–8 en verdieping
Bij $T_s=20$ ms en een uitgangsupdate 4 ms na opname ligt de modelvertraging in $[4,24)$ ms. Bij uniforme pulsfasen wordt een puls van 10 ms in ongeveer de helft van de gevallen opgenomen. Een puls van 30 ms wordt in het ideale model altijd minstens eenmaal opgenomen. De simulator kan deterministisch meerdere fasen aflopen. Een echte installatie kan door filters en I/O-updates andere grenzen geven. Beoordeel de verschillen aan de hand van geregistreerde flanken, taakperiode en meetresolutie.

Vergelijk de relais- en PLC-curven bij gelijke toevoer en dezelfde pomptoewijzing. De relaisopstelling heeft ook vertraging door mechanische en elektrische responstijd. Controleer of een niveauverschil in grootte verenigbaar is met $Delta h approx (dif h/dif t) Delta t$ rond de schakelgrens. Verlang bij de verdieping een onafhankelijke terugmelding, een tijdvenster en een test van gemeenschappelijke oorzaken. Met twee pompen aan één uitgevallen voeding kan de reservepomp geen overname leveren.
