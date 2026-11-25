import json
from pathlib import Path
from pypdf import PdfReader,PdfWriter
all_scripts={}
for n in (1,2):
 r=PdfReader(f'output/pdf/Rubriek_Memo{n}_invulbaar.pdf')
 fs=r.get_fields()
 all_scripts[str(n)]={name:str(f['/AA']['/C']['/JS']) for name,f in fs.items() if '/AA' in f and '/C' in f['/AA']}
 values={name:('/Yes' if name=='na_3' else '/Off' if name.startswith('na_') else '/Voldoende' if f['/FT']=='/Btn' else 'Voorbeeld') for name,f in fs.items()}
 values.update({f'score_{i}':'2' if i==1 else '3' for i in range(1,6)})
 values.update(totaal='12',maximum='24',norm='1,5',eindcijfer='5,75',sterke_punten='Heldere context.\nDuidelijk doel.\nGoede onderbouwing.\nVerzorgde tekst.\nLeesbare figuren.',verbeteractie='Maak de aanpak concreter.\nBenoem aannames.\nLicht labels toe.\nVerbind conclusies met het doel.\nBeschrijf vervolgstappen.')
 values.update(totaal='14',maximum='28')
 w=PdfWriter();w.clone_document_from_reader(r);w.update_page_form_field_values(None,values,auto_regenerate=False);w.write(f'tmp/pdfs/memo{n}-test.pdf')
 check=PdfReader(f'tmp/pdfs/memo{n}-test.pdf')
 assert all(check.get_fields()[k]['/V']==v for k,v in values.items())
 widgets=[a.get_object() for p in check.pages for a in p.get('/Annots',[]) if a.get_object().get('/Subtype')=='/Widget']
 assert len(widgets)==74
 for a in widgets:
  f=a.get('/Parent',a).get_object()
  assert f['/V']==values[f['/T']]
  assert a['/AP']['/N']
  assert a.get('/BS',{}).get('/W',0)>0
  if f['/T'].startswith('na_'): assert a['/AS']==values[f['/T']]
 print(f'Memo {n}: 44 velden, 74 widgets, kaders, N/A-keuzes en opgeslagen waarden gecontroleerd.')
Path('tmp/pdfs/memo_calculations.json').write_text(json.dumps(all_scripts),encoding='utf-8')
