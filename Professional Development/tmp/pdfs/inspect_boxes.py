from pypdf import PdfReader
r = PdfReader('2026-2027/Presentaties/presentatie2/Rubriek_Presentatie2.pdf')
for p in r.pages:
    print('PAGE')
    def visit(op, args, cm, tm):
        if op == b're' and abs(float(args[2])-7.5)<1:
            print(list(args), cm)
    p.extract_text(visitor_operand_before=visit)
