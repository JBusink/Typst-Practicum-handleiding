import json
from pathlib import Path
from pypdf import PdfReader, PdfWriter
r=PdfReader('output/pdf/Rubriek_Presentatie1_invulbaar_norm.pdf')
fields=r.get_fields()
Path('tmp/pdfs/p1_calculations.json').write_text(json.dumps({n:str(f['/AA']['/C']['/JS']) for n,f in fields.items() if '/AA' in f and '/C' in f['/AA']}),encoding='utf-8')
values={n:('/Voldoende' if f['/FT']=='/Btn' else 'Voorbeeld') for n,f in fields.items()}
values.update({f'score_{i}':'1' for i in range(1,6)})
values.update(totaal='5',norm='1,5',eindcijfer='5,75',sterke_punten='Heldere context.\nConcreet doel.\nLogische opbouw.\nLeesbare visual.\nGoede voorbereiding.',verbeteractie='Licht de aannames toe.\nVergroot de labels.\nOnderbouw de keuzes.\nBenoem beperkingen.\nFormuleer een vervolgstap.')
w=PdfWriter()
w.clone_document_from_reader(r)
w.update_page_form_field_values(None,values,auto_regenerate=False)
w.write('tmp/pdfs/p1-test.pdf')
check=PdfReader('tmp/pdfs/p1-test.pdf')
for n,v in values.items(): assert check.get_fields()[n]['/V']==v
count=0
for p in check.pages:
 for ref in p['/Annots']:
  a=ref.get_object()
  if a.get('/Subtype')!='/Widget':continue
  count+=1
  f=a.get('/Parent',a).get_object()
  assert f['/V']==values[f['/T']]
  assert a['/AP']['/N']
assert count==35
print('25 velden en 35 widgets gecontroleerd.')
