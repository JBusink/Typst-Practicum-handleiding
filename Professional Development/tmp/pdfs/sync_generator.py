from pathlib import Path
p=Path('2026-2027/Presentaties/presentatie1/maak_invulbare_rubriek.py')
s=p.read_text(encoding='utf-8-sig').replace('import json','import json\nimport typst')
s=s.replace('Rubriek_Presentatie1_deelcriteria_invulbaar.pdf','Rubriek_Presentatie1_invulbaar_kaders.pdf')
start=s.index('    stream = BytesIO()')
end=s.index("    form = writer.root_object['/AcroForm']")
s=s[:start]+'''    # Typst bepaalt alle tekst, opmaak en veldposities; geen tweede layout in Python.
    source = PdfReader(BytesIO(typst.compile(str(HERE / 'Rubriek_Presentatie1.typ'), root=str(ROOT))))
    assert len(source.pages) == 2, 'De rubriek moet op twee pagina’s passen.'
    stream = BytesIO()
    c = canvas.Canvas(stream, pagesize=(841.8898, 595.2756))
    for page in source.pages:
        retained = ArrayObject()
        for ref in page.get('/Annots', []):
            a = ref.get_object()
            uri = str(a.get('/A', {}).get('/URI', ''))
            if not uri.startswith('https://form.invalid/'):
                retained.append(ref)
                continue
            parts = uri.removeprefix('https://form.invalid/').split('/')
            kind, name = parts[:2]
            x,y,right,top = map(float,a['/Rect'])
            if kind == 'radio':
                # Namen zijn stabiel en onafhankelijk van de pagina-indeling.
                name = 'criterium_%02d' % int(name.split('_')[1])
                c.acroForm.radio(name=name,value=parts[2],tooltip=name+': '+parts[2],
                    x=x,y=y,size=min(right-x,top-y),buttonStyle='check',shape='square',
                    borderWidth=0.6,borderColor=black,fillColor=white,textColor=black,fieldFlags='radio')
            else:
                c.acroForm.textfield(name=name,tooltip=name.replace('_',' '),
                    x=x,y=y,width=right-x,height=top-y,fontName='Helvetica',fontSize=9,
                    borderWidth=0.5,borderColor=black,fillColor=white,textColor=black,
                    fieldFlags='multiline' if kind=='multi' else '',maxlen=1500 if kind=='multi' else 80)
        page[NameObject('/Annots')] = retained
        c.showPage()
    c.save()
    writer = PdfWriter()
    writer.append(PdfReader(stream))
    for page, background in zip(writer.pages,source.pages):
        page.merge_page(background,over=False)
    # Ook de reguliere PDF naast het Typst-bestand wordt uit dezelfde bron vernieuwd.
    static = PdfWriter()
    for page in source.pages:
        static.add_page(page)
    static.write(HERE / 'Rubriek_Presentatie1.pdf')
''' + s[end:]
p.write_text(s,encoding='utf-8')
