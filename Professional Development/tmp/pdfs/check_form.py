from pathlib import Path
from pypdf import PdfReader, PdfWriter

path = Path('output/pdf/Rubriek_Presentatie2_invulbaar.pdf')
r = PdfReader(path)
values = {name: '/Voldoende' if f['/FT'] == '/Btn' else '7,5'
          for name, f in r.get_fields().items()}
values.update(student='Voorbeeldstudent / 123456', beoordelaar='Voorbeelddocent',
              datum='18-11-2026', sterke_punten='Heldere technische uitleg.\nGoede verwijzingen naar de illustratie.',
              verbeteractie='Licht de aannames verder toe.\nMaak kleine labels beter leesbaar.')
w = PdfWriter()
w.clone_document_from_reader(r)
w.update_page_form_field_values(None, values, auto_regenerate=False)
w.write('tmp/pdfs/ingevuld-test.pdf')
check = PdfReader('tmp/pdfs/ingevuld-test.pdf')
for name, field in check.get_fields().items():
    assert field['/V'] == values[name], name
for page in check.pages:
    for ref in page.get('/Annots', []):
        a = ref.get_object()
        if a.get('/Subtype') != '/Widget':
            continue
        parent = a.get('/Parent', a).get_object()
        assert parent['/V'] == values[parent['/T']]
        assert a['/AP']['/N']
        if parent['/FT'] == '/Btn':
            assert a['/AS'] == ('/Voldoende' if '/Voldoende' in a['/AP']['/N'] else '/Off')
print('25 velden en 53 widgets gecontroleerd; opgeslagen waarden en keuzestatus correct.')
