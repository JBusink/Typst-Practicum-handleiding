"""Compileer de memo-rubrieken en voeg interactieve velden toe.

Vereist: typst, reportlab en pypdf. Criteria staan in deelcriteria_memo1.json en deelcriteria_memo2.json;
alle opmaak en veldposities staan in de bijbehorende Typst-bestanden.
"""
from pathlib import Path
from io import BytesIO
import json
import typst
from reportlab.pdfgen import canvas
from reportlab.lib.colors import black, white
from pypdf import PdfReader, PdfWriter
from pypdf.generic import DictionaryObject, NameObject, TextStringObject, NumberObject, ArrayObject

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]

def calculation(name, group_ids):
    selected = {int(name.split('_')[1]): group_ids[int(name.split('_')[1])]} if name.startswith('score_') else group_ids
    js = 'var groups = ' + json.dumps(selected) + ''';
var total = 0, maximum = 0, complete = true;
for (var group in groups) {
    for (var i = 0; i < groups[group].length; i++) {
        var id = groups[group][i];
        if (this.getField("na_" + id).value === "Yes") continue;
        maximum += 2;
        var value = this.getField("criterium_" + (id < 10 ? "0" : "") + id).value;
        if (value === "Uitstekend") total += 2;
        else if (value === "Voldoende") total += 1;
        else if (value !== "Onvoldoende") complete = false;
    }
}
event.value = complete ? total : "";
'''
    if name.startswith('score_'):
        js += 'if (maximum === 0) event.value = "N/A";'
    elif name == 'maximum':
        js += 'event.value = maximum;'
    elif name == 'eindcijfer':
        js += '''var s = String(this.getField("norm").value).replace(/\\s/g, "").replace(",", ".");
var norm = Number(s);
event.value = complete && maximum > 0 && s !== "" && isFinite(norm)
    ? (total / maximum * (10 - norm) + norm).toFixed(2).replace(".", ",") : "";'''
    return js


def create(number):
    OUTPUT = ROOT / f"output/pdf/Rubriek_Memo{number}_invulbaar.pdf"
    groups = json.loads((HERE / f'deelcriteria_memo{number}.json').read_text(encoding='utf-8'))
    group_ids = {}
    count = 0
    for i,g in enumerate(groups,1):
        group_ids[i] = list(range(count+1,count+len(g['criteria'])+1))
        count += len(g['criteria'])
    # Typst bepaalt alle tekst, opmaak en veldposities; geen tweede layout in Python.
    source = PdfReader(BytesIO(typst.compile(str(HERE / f'Rubriek_memo{number}.typ'), root=str(ROOT))))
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
            elif kind == 'check':
                c.acroForm.checkbox(name=name,tooltip='Subcriterium niet van toepassing',
                    x=x,y=y,size=min(right-x,top-y),buttonStyle='check',
                    borderWidth=0.6,borderColor=black,fillColor=white,textColor=black)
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
    static.write(HERE / f'Rubriek_memo{number}.pdf')
    form = writer.root_object['/AcroForm']
    order = ArrayObject()
    for ref in form['/Fields']:
        f=ref.get_object()
        name=f['/T']
        if name.startswith('score_') or name in ('totaal','maximum','eindcijfer'):
            js=calculation(name, group_ids)
            f[NameObject('/Ff')]=NumberObject(1)
            f[NameObject('/AA')]=DictionaryObject({NameObject('/C'):DictionaryObject({
                NameObject('/S'):NameObject('/JavaScript'),NameObject('/JS'):TextStringObject(js)})})
            order.append(ref)
        elif name == 'norm':
            f[NameObject('/AA')]=DictionaryObject({NameObject('/V'):DictionaryObject({
                NameObject('/S'):NameObject('/JavaScript'),NameObject('/JS'):TextStringObject('var s=String(event.value).replace(/\\s/g, "").replace(",", "."); if(s!=="" && !isFinite(Number(s))){app.alert("Vul een getal in voor de norm.");event.rc=false;}')})})
    form[NameObject('/CO')]=order
    writer.update_page_form_field_values(None, {'maximum': str(count*2)}, auto_regenerate=False)
    OUTPUT.parent.mkdir(parents=True,exist_ok=True)
    writer.write(OUTPUT)
    result=PdfReader(OUTPUT)
    assert len(result.get_fields()) == 44
    print(OUTPUT)


if __name__ == '__main__':
    for number in (1, 2):
        create(number)
        typst.compile(str(HERE / f"memo{number}.typ"), output=str(HERE / f"memo{number}.pdf"), root=str(ROOT))

