"""Bind source exhibits to candidate evidence. No semantic match is inferred."""
from pathlib import Path as P
import json,hashlib,subprocess,re,sys,os
os.chdir(P(__file__).resolve().parent)
cases=json.loads(P('cases.json').read_text())
assert [x['id'] for x in cases]==[s+str(i+1) for s,n in [('A',29),('B',12)] for i in range(n)]
v=P('../../ernos-labs-sft-platform')
c=json.loads(P('../COVERAGE.json').read_text())
claims={x['claim_id']:x for x in c['claims']}
rev=c['source_commit']
def sha(b):return hashlib.sha256(b).hexdigest()
def local(p):return sha((P('..')/p).read_bytes())
git=subprocess.Popen(['git','-C',str(v),'cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
def blob(p):
 git.stdin.write((rev+':'+p+'\n').encode());git.stdin.flush()
 header=git.stdout.readline().split()
 assert len(header)==3 and header[1]==b'blob',(p,header)
 b=git.stdout.read(int(header[2]));assert git.stdout.read(1)==b'\n'
 return b
out=dict(v3=rev,registry=local('COVERAGE.json'),cases=sha(P('cases.json').read_bytes()),originals={},candidates={})
for x in cases:
 assert x['originals']
 for p in x['originals']:out['originals'][p]=local(p)
for k in sorted(set(sum([x['candidates'] for x in cases],[]))):
 y=claims[k];base='claims/'+k+'/'
 cert=blob(base+'certificate.json');z=json.loads(cert)
 assert z['claim_id']==k
 reg=json.loads(blob(base+'registration.json'))
 mods={}
 for p in y.get('lean_modules',[]):
  if not isinstance(p,str) or not p.endswith('.lean'):continue
  b=(P('..')/p).read_bytes()
  mods[p]=dict(sha256=sha(b),declarations=re.findall(r'^(?:private )?(?:theorem|lemma)\s+([^\s(:]+)',b.decode(),re.M))
 out['candidates'][k]=dict(certificate=sha(cert),execution_file=z.get('execution_file'),registered_by=reg.get('registered_by'),statement=y['statement'],registration_text_matches=reg['statement']==y['statement'],status=y['lean_status'],modules=mods,scope=y.get('verified_scope'))
git.stdin.close();assert git.wait()==0
b=json.dumps(out,sort_keys=True,indent=2,ensure_ascii=False)+'\n'
p=P('bindings.json')
if '--write' in sys.argv:p.write_text(b)
assert p.read_text()==b
print(len(cases),len(out['originals']),len(out['candidates']))
