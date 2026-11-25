from pathlib import Path
import json
from pypdf import PdfReader,PdfWriter
scripts={}
for n in (1,2):
 r=PdfReader(f'output/pdf/Rubriek_Presentatie{n}_invulbaar_na.pdf')
 fields=r.get_fields(); count=15 if n==1 else 14
 scripts[str(n)]={k:str(v['/AA']['/C']['/JS']) for k,v in fields.items() if '/AA' in v and '/C' in v['/AA']}
 values={k:('/Yes' if k=='na_1' else '/Off' if k.startswith('na_') else '/Voldoende' if v['/FT']=='/Btn' else 'Voorbeeld') for k,v in fields.items()}
 for i,length in enumerate([3,3,4,3,2] if n==1 else [3,3,4,2,2],1): values[f'score_{i}']=str(length-(i==1))
 values.update(norm='1,5',totaal=str(count-1),maximum=str(2*(count-1)),eindcijfer='5,75',sterke_punten='Regel 1\nRegel 2\nRegel 3\nRegel 4\nRegel 5')
 w=PdfWriter();w.clone_document_from_reader(r);w.update_page_form_field_values(None,values,auto_regenerate=False);w.write(f'tmp/pdfs/pna{n}-test.pdf')
 check=PdfReader(f'tmp/pdfs/pna{n}-test.pdf')
 assert all(check.get_fields()[k]['/V']==v for k,v in values.items())
 for p in check.pages:
  for ref in p.get('/Annots',[]):
   a=ref.get_object()
   if a.get('/Subtype')!='/Widget':continue
   f=a.get('/Parent',a).get_object()
   assert f['/V']==values[f['/T']]
   assert a['/AP']['/N']
   if f['/T'].startswith('na_'): assert a['/AS']==values[f['/T']]
 print(f'Presentatie {n}: velden, waarden en N/A-keuzes gecontroleerd.')
Path('tmp/pdfs/pna-calculations.json').write_text(json.dumps(scripts))
