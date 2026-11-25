from pathlib import Path
import re,json
root=Path.cwd()
base=root/'2026-2027/Presentaties'
p2=base/'presentatie2'
source=(p2/'Rubriek_Presentatie2.typ').read_text(encoding='utf-8-sig')
groups=[]
for chunk in re.split(r'  onderdeel\("',source)[1:]:
 title=chunk.split('"',1)[0]
 rows=re.findall(r'\.\.criterium\(\[([^]]*)\],\s*\[([^]]*)\],\s*\[([^]]*)\],\s*\[([^]]*)\]\)',chunk)
 groups.append({'titel':title,'criteria':[list(r) for r in rows]})
assert [len(g['criteria']) for g in groups]==[3,3,2,4,2]
groups=[groups[i] for i in (0,1,3,4,2)]
for i,g in enumerate(groups,1):
 g['titel']=re.sub(r'^\d+\.',str(i)+'.',g['titel'])
 for j,row in enumerate(g['criteria'],1): row[0]=re.sub(r'^\d+\.\d+',f'{i}.{j}',row[0])
(p2/'deelcriteria.json').write_text(json.dumps(groups,ensure_ascii=False,indent=2),encoding='utf-8')
memo=(root/'2026-2027/Memos/Rubriek_memo1.typ').read_text(encoding='utf-8-sig')
generator=(root/'2026-2027/Memos/maak_invulbare_rubrieken.py').read_text(encoding='utf-8-sig')
for n in (1,2):
 folder=base/f'presentatie{n}'
 if n==1:
  t=(folder/'Rubriek_Presentatie1.typ').read_text(encoding='utf-8-sig')
  t=t.replace('10.3pt','14pt').replace('column-gutter: 5pt','column-gutter: 6pt').replace('colspan: 4','colspan: 5')
  t=t.replace('columns: (23%, 26%, 26%, 25%)','columns: (18%, 26%, 26%, 25%, 5%)')
  t=t.replace('[*Onvoldoende (0 punten)*]),','[*Onvoldoende (0 punten)*], [*N/A*]),')
  t=t.replace('niveau(rij.at(3), start + j + 1, "Onvoldoende"))','niveau(rij.at(3), start + j + 1, "Onvoldoende"), veld("na_" + str(start + j + 1), breedte: 14pt, hoogte: 14pt, soort: "check"))')
  t=t.replace('hoogte: 6mm) / 30','hoogte: 6mm) / #veld("maximum", breedte: 15mm, hoogte: 6mm)')
 else:
  t=memo.replace('../../Template','../../../Template').replace('Rubriek Memo 1','Rubriek Presentatie 2').replace('deelcriteria_memo1.json','deelcriteria.json').replace('Technische stage · context, doel en aanpak','~ week 13 · Wetenschappelijke illustratie op één slide · 6 minuten').replace('15 subcriteria, maximaal 30','14 subcriteria, maximaal 28')
 t=t.replace('totaal / 30 *','totaal / toepasselijke punten *')
 (folder/f'Rubriek_Presentatie{n}.typ').write_text(t,encoding='utf-8')
 s=generator.replace('ROOT = HERE.parents[1]','ROOT = HERE.parents[2]')
 s=s.replace('def create(number):',f'def create(number={n}):')
 s=s.replace('Rubriek_Memo{number}_invulbaar.pdf','Rubriek_Presentatie{number}_invulbaar_na.pdf').replace("f'deelcriteria_memo{number}.json'","'deelcriteria.json'").replace('Rubriek_memo{number}','Rubriek_Presentatie{number}')
 s=s.replace('== 44',f'== {46 if n==1 else 42}')
 s=s[:s.index("if __name__ == '__main__':")]+"if __name__ == '__main__':\n    create()\n"
 (folder/'maak_invulbare_rubriek.py').write_text(s,encoding='utf-8')
