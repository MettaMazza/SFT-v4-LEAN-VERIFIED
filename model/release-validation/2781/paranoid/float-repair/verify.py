from pathlib import Path as P
import hashlib,json,os
base=P(__file__).resolve().parent
B=P(os.environ.get('B',str(P.home()/'.elan/toolchains/leanprover--lean4---v4.35.0/bin')))
def digest(p):
 return hashlib.sha256(p.read_bytes()).hexdigest()
V=P('/Volumes/SFTReleaseBuild/native-fresh-20261213')
inputs=V/'logs/normal.31IYfCZ1/batches/group.Uuyi7qFt/8.inputs'
rows=[line.split() for line in inputs.read_text().splitlines() if '/FloatText.' in line]
assert len(rows)==3
for h,p in rows: assert digest(V/p)==h
for label in ['trial3','safe19','total21']:
 d=base/label
 f=d/'model.ndjson'
 h=digest(f)
 assert h==(d/'accepted').read_text() and b'"axiom":' not in f.read_bytes()
 assert (d/'scope').read_text()==(base.parent/'0017aFloat/scope').read_text()
 assert (d/'lake.log').read_text().splitlines()[-1]=='Uses no axioms'
 cfg=json.loads((d/'nanoda.json').read_text())
 assert cfg['export_file_path']==str(f) and cfg['permitted_axioms']==[] and cfg['unpermitted_axiom_hard_error']
 for name in ['lake','lean4lean','nanoda_bin','leanchecker-paranoid','con-leche','con-ron']:
  a,b,args=json.loads((d/(name+'.ok')).read_text())
  assert a==h and b==digest(B/name) and args[0]==name
  assert args[-1]==str(d/'nanoda.json' if name=='nanoda_bin' else f)
  assert '--trusted' not in args
 print(label,h,'6/6 Uses no axioms')
