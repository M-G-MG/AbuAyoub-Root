import ast,sys,zipfile,pathlib
src=pathlib.Path(sys.argv[1]).read_text(encoding='utf-8')
P=next(ast.literal_eval(n.value) for n in ast.parse(src).body if isinstance(n,ast.Assign) and n.targets[0].id=='PACKAGES')
rows=[x for v in P.values() for x in v]
d=pathlib.Path('debloat')
(d/'packages.txt').write_bytes(''.join(f'{a}|{b}\n' for a,b in rows).encode())
with zipfile.ZipFile('Redmi-A5-Debloat.zip','w',zipfile.ZIP_DEFLATED) as z:
    for n in ['module.prop','action.sh','restore.sh','packages.txt']:
        b=(d/n).read_bytes(); assert b'\r' not in b,n
        z.writestr(n,b)
print(len(rows),'packages',len({a for a,_ in rows}),'unique'); print(zipfile.ZipFile('Redmi-A5-Debloat.zip').namelist())
