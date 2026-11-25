from pypdf import PdfReader, PdfWriter
r = PdfReader('output/pdf/Rubriek_Presentatie2_invulbaar_norm.pdf')
values = {f'criterium_{i:02d}': '/Voldoende' for i in range(1, 15)}
values.update(norm='1,5', totaal='14', eindcijfer='5,75',
              score_techniek='3', score_mondeling='3', score_vormgeving='4',
              score_onderschrift='2', score_vragen='2',
              sterke_punten='Heldere uitleg van de technische werking.\nGoede samenhang tussen de onderdelen.\nDuidelijke kernboodschap.\nDe voorbeelden ondersteunen het verhaal.\nVragen worden zorgvuldig beantwoord.',
              verbeteractie='Maak kleine labels groter.\nVerduidelijk de aannames.\nLicht de symbolen toe.\nBenoem de belangrijkste beperking.\nRond af met de technische kernboodschap.')
w = PdfWriter()
w.clone_document_from_reader(r)
w.update_page_form_field_values(None, values, auto_regenerate=False)
w.write('tmp/pdfs/norm-test.pdf')
check = PdfReader('tmp/pdfs/norm-test.pdf')
for n,v in values.items():
    assert check.get_fields()[n]['/V'] == v
for p in check.pages:
    for ref in p.get('/Annots', []):
        a = ref.get_object()
        if a.get('/Subtype') != '/Widget': continue
        f = a.get('/Parent', a).get_object()
        if f['/T'] in values:
            assert f['/V'] == values[f['/T']]
            assert a['/AP']['/N']
assert len(check.trailer['/Root']['/AcroForm']['/CO']) == 7
print('Veldwaarden, widgets, verschijningsvormen en berekeningsvolgorde gecontroleerd.')
