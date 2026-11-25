from pathlib import Path
import json

root=Path.cwd()
folder=root/'2026-2027/Memos'
general=[
['Lengte en inlevering','Binnen de afgesproken termijn ingeleverd; bondig en maximaal 4 A4.','Op tijd ingeleverd en maximaal 4 A4; tekst kan beknopter.','Te laat ingeleverd of langer dan 4 A4.'],
['Taal en lay-out','Correcte taal en verzorgde, consistente lay-out ondersteunen de leesbaarheid.','Tekst en lay-out leesbaar, met kleine fouten of inconsistenties.','Taalfouten of onoverzichtelijke lay-out belemmeren het begrip.'],
['Bronnen en eigen werk','Bronnen zorgvuldig vermeld; eigen werk herkenbaar; eventueel AI-gebruik met prompts verantwoord.','Bronnen en eventueel AI-gebruik herkenbaar verantwoord, met kleine onvolkomenheden.','Bronnen of verantwoording van AI-gebruik ontbreken; overgenomen werk niet herkenbaar.']]
data={1:[
('Introductie',[
['Context en toepassing','Onderzoeksveld en toepassing helder beschreven en overtuigend verbonden.','Onderzoeksveld en toepassing grotendeels duidelijk beschreven.','Context of toepassing ontbreekt of blijft onduidelijk.'],
['Werkingsprincipe','Werkingsprincipe correct en helder uitgelegd voor een medestudent.','Belangrijkste werking begrijpelijk; enkele details of toelichting ontbreken.','Werkingsprincipe onduidelijk, onvolledig of wezenlijk onjuist.'],
['Opbrengst en uitdagingen','Duidelijk wat de technologie oplevert, welke problemen zij oplost en welke uitdagingen resteren.','Opbrengst en belangrijkste ontwikkelingen of uitdagingen herkenbaar toegelicht.','Opbrengst, ontwikkelingen of belangrijke uitdagingen ontbreken.']]),
('Doel',[
['Stagedoel','Concreet geformuleerd wat aan het einde van de stage bereikt moet zijn.','Beoogde opbrengst van de stage is herkenbaar beschreven.','Stagedoel of beoogde opbrengst blijft onduidelijk.'],
['Afbakening','Doel scherp afgebakend; eventuele subdoelen sluiten logisch aan.','Afbakening voldoende herkenbaar, met enkele open punten.','Doel te breed of afbakening ontbreekt.'],
['Rol van de student','Eigen rol en bijdrage helder onderscheiden van het bredere project.','Eigen rol en bijdrage grotendeels duidelijk beschreven.','Eigen rol of bijdrage ontbreekt of blijft onduidelijk.']]),
('Planning, overdracht en labjournaal',[
['Planning en volledigheid','Activiteiten, volgorde en tijdsduur helder; nog uit te zoeken stappen expliciet benoemd.','Planning grotendeels duidelijk; enkele stappen of tijdsinschattingen beperkt uitgewerkt.','Planning onduidelijk of essentiële stappen ontbreken.'],
['Data-, werkbeheer en overdracht','Opslag, versiebeheer en overdracht concreet uitgewerkt; werk blijft bruikbaar voor de vakgroep.','Opslag en overdracht beschreven; structuur of versiebeheer beperkt uitgewerkt.','Data- en werkbeheer of overdracht ontbreken of zijn onbruikbaar.'],
['Labjournaal en reproduceerbaarheid','Meetcondities, parameters en resultaten worden vastgelegd en gekoppeld aan de dataopslag.','Gebruik van het labjournaal beschreven; koppeling met data of meetdetails kan beter.','Labjournaal ontbreekt of experimentele handelingen zijn niet navolgbaar.']]),
('Opstelling en eerste resultaten',[
['Schets en meetprincipe','Schets maakt de opstelling en het meetprincipe volledig en correct begrijpelijk.','Opstelling en meetprincipe grotendeels herkenbaar in de schets.','Schets ontbreekt of essentiële onderdelen en werking blijven onduidelijk.'],
['Beschrijving en selectie','Tekst beschrijft apparatuur en werkwijze volledig, reproduceerbaar en zonder onnodige details.','Beschrijving grotendeels duidelijk; enkele details of toelichting ontbreken.','Essentiële informatie ontbreekt of onnodige details belemmeren het begrip.'],
['Eerste resultaten','Eerste observaties, tests of kalibraties correct weergegeven en helder verbonden met de opstelling.','Eerste resultaten grotendeels duidelijk en passend bij de opstelling.','Eerste resultaten of tests ontbreken, zijn onduidelijk of passen niet bij de opstelling.']]),
('Algemene criteria',general)],
2:[
('Voortgang en resultaten',[
['Voortgang','Volledig en concreet beeld van de voortgang ten opzichte van vorige rapportages.','Voortgang globaal beschreven; enkele ontwikkelingen blijven onduidelijk.','Voortgang nauwelijks beschreven of niet te volgen.'],
['Resultaten en toelichting','Resultaten volledig, helder en logisch toegelicht.','Resultaten grotendeels duidelijk; details of structuur kunnen beter.','Resultaten onvolledig, onduidelijk of onsamenhangend toegelicht.'],
['Analyses en onderbouwing','Analyses correct uitgevoerd en overtuigend onderbouwd.','Analyses grotendeels correct; onderbouwing deels beperkt.','Analyses ontbreken, zijn wezenlijk foutief of niet onderbouwd.']]),
('Discussie en volgende stappen',[
['Interpretatie en stagedoel','Resultaten helder geïnterpreteerd en overtuigend gekoppeld aan het stagedoel.','Interpretatie grotendeels duidelijk; relatie met het stagedoel herkenbaar.','Interpretatie onduidelijk of verband met het stagedoel ontbreekt.'],
['Conclusies, inzichten en beperkingen','Conclusies logisch onderbouwd; belangrijke inzichten en beperkingen expliciet benoemd.','Conclusies grotendeels logisch; enkele inzichten en beperkingen benoemd.','Conclusies onlogisch of inzichten en belangrijke beperkingen ontbreken.'],
['Vervolgstappen','Concrete, haalbare vervolgstappen volgen logisch uit de resultaten en discussie.','Vervolgstappen herkenbaar en grotendeels haalbaar, maar nog globaal.','Vervolgstappen ontbreken, zijn onhaalbaar of sluiten niet aan.']]),
('Schematische tekening en toelichting',[
['Digitale schets en juistheid','Professionele digitale schets geeft de experimentele situatie volledig en correct weer.','Digitale schets grotendeels duidelijk en representatief; kleine onvolkomenheden.','Schets onduidelijk, incompleet of onjuist; digitale uitwerking ontbreekt.'],
['Toelichting en onderschrift','Toelichting en onderschrift maken de opstelling zelfstandig begrijpelijk en reproduceerbaar.','Toelichting en onderschrift grotendeels begrijpelijk; enkele details ontbreken.','Toelichting of onderschrift ontbreekt of maakt de opstelling onvoldoende begrijpelijk.'],
['Uitvoering en beperkingen','Belangrijke uitvoeringsdetails en beperkingen helder en gericht toegelicht.','Belangrijkste uitvoeringsdetails en beperkingen herkenbaar benoemd.','Essentiële uitvoeringsdetails of beperkingen ontbreken.']]),
('Opmaak figuren en onderschrift',[
['Nummering, labels en vormgeving','Figuren professioneel en consistent opgemaakt, met correcte nummering en leesbare labels.','Figuren leesbaar; kleine onvolkomenheden in labels, nummering of opmaak.','Figuren slordig of onvolledig; essentiële labels of nummering ontbreken.'],
['Selectie en relevantie','Beknopte selectie van relevante figuren; geen overbodige data.','Figuren grotendeels relevant; enkele overbodige figuren of details.','Veel irrelevante of overbodige data; relevante figuren ontbreken.'],
['Onderschrift en interpretatie','Figuur en onderschrift zelfstandig leesbaar; elementen uitgelegd en interpretatie ondersteund.','Onderschrift grotendeels duidelijk; figuur ondersteunt de interpretatie deels.','Onderschrift of uitleg van elementen ontbreekt; interpretatie onvoldoende ondersteund.']]),
('Algemene criteria',general)]}

base=(root/'2026-2027/Presentaties/presentatie1/Rubriek_Presentatie1.typ').read_text(encoding='utf-8-sig')
for n,sections in data.items():
    groups=[]
    for i,(title,criteria) in enumerate(sections,1):
        groups.append({'titel':f'{i}. {title}','criteria':[[f'{i}.{j} {row[0]}',*row[1:]] for j,row in enumerate(criteria,1)]})
    (folder/f'deelcriteria_memo{n}.json').write_text(json.dumps(groups,ensure_ascii=False,indent=2),encoding='utf-8')
    typ=base.replace('../../../Template','../../Template').replace('Rubriek Presentatie 1',f'Rubriek Memo {n}').replace('deelcriteria.json',f'deelcriteria_memo{n}.json')
    typ=typ.replace('Week 5 · context, doel en meetopstelling · ongeveer 8 minuten', 'Technische stage · '+('context, doel en aanpak' if n==1 else 'voortgang, resultaten en vervolgstappen'))
    start=typ.index('#v(3mm)\n#grid(columns: (1.6fr')
    end=typ.index('#pagebreak()',start)
    typ=typ[:start]+typ[end:]
    (folder/f'Rubriek_memo{n}.typ').write_text(typ,encoding='utf-8')
    task=folder/f'memo{n}.typ'
    text=task.read_text(encoding='utf-8-sig')
    text=text.replace('  documenttype: "Opdrachtbeschrijving",','  documenttype: "Opdrachtbeschrijving",\n  toon-header: false,\n  titelruimte: 1mm,')
    text=text.replace('selctie','selectie')
    task.write_text(text,encoding='utf-8')

# Zelfde Typst -> AcroForm-proces als Presentatie 1, parametriseer voor beide memo’s.
s=(root/'2026-2027/Presentaties/presentatie1/maak_invulbare_rubriek.py').read_text(encoding='utf-8-sig')
s=s.replace('ROOT = HERE.parents[2]','ROOT = HERE.parents[1]')
s=s.replace("OUTPUT = ROOT / 'output/pdf/Rubriek_Presentatie1_invulbaar_kaders.pdf'",'')
s=s.replace("HERE.parent / 'presentatie2/maak_invulbare_rubriek.py'","HERE.parent / 'Presentaties/presentatie2/maak_invulbare_rubriek.py'")
s=s.replace('def create():','def create(number):\n    OUTPUT = ROOT / f"output/pdf/Rubriek_Memo{number}_invulbaar.pdf"')
s=s.replace("HERE / 'deelcriteria.json'","HERE / f'deelcriteria_memo{number}.json'")
s=s.replace("HERE / 'Rubriek_Presentatie1.typ'","HERE / f'Rubriek_memo{number}.typ'")
s=s.replace("HERE / 'Rubriek_Presentatie1.pdf'","HERE / f'Rubriek_memo{number}.pdf'")
s=s.replace('== 30','== 28').replace('    create()','    for number in (1, 2):\n        create(number)\n        typst.compile(str(HERE / f"memo{number}.typ"), output=str(HERE / f"memo{number}.pdf"), root=str(ROOT))')
s=s.replace('Compileer Rubriek_Presentatie1.typ','Compileer de memo-rubrieken').replace('Criteria staan in deelcriteria.json;','Criteria staan in deelcriteria_memo1.json en deelcriteria_memo2.json;').replace('alle opmaak en veldposities staan in Rubriek_Presentatie1.typ.','alle opmaak en veldposities staan in de bijbehorende Typst-bestanden.')
(folder/'maak_invulbare_rubrieken.py').write_text(s,encoding='utf-8')
