from pathlib import Path
import ast,subprocess,hashlib,json
w=Path('work');stage=w/'pinned_analytical2029';repo='/Volumes/One Touch/ernos-labs-sft-platform';commit='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1'
t=ast.parse((stage/'sft/chemistry/analytical_terminal_batch_v1.py').read_text());env={}
for n in t.body:
 if isinstance(n,ast.Assign) and isinstance(n.targets[0],ast.Name) and n.targets[0].id in ['ANALYSIS_PATH','ANALYSIS_HASH','AUTHORITIES']:
  name=n.targets[0].id
  if name=='AUTHORITIES':
   class Replace(ast.NodeTransformer):
    def visit_Name(self,n): return ast.Constant(env[n.id]) if n.id in env else n
   n.value=Replace().visit(n.value)
  env[name]=ast.literal_eval(n.value)
p=subprocess.Popen(['git','-C',repo,'cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
items={x['path']:x for x in json.loads((w/'analytical2029_source_pin.json').read_text())['files']}
def get(rel,expected=None):
 p.stdin.write((commit+':'+rel+'\n').encode());p.stdin.flush();header=p.stdout.readline().decode().split();assert len(header)==3 and header[1]=='blob',(rel,header)
 b=p.stdout.read(int(header[2]));assert p.stdout.read(1)==b'\n';h=hashlib.sha256(b).hexdigest()
 if expected:assert expected=='sha256:'+h,(rel,h,expected)
 q=stage/rel;q.parent.mkdir(parents=True,exist_ok=True);q.write_bytes(b);items[rel]=dict(path=rel,bytes=len(b),sha256=h)
for rel,h in env['AUTHORITIES']:get(rel,h)
analysis=json.loads((stage/env['ANALYSIS_PATH']).read_text())
for x in analysis['complete_source_manifest']:get(x['path'],x['sha256'])
for rel in ['sft/chemistry/generated_law.py','sft/chemistry/generated_observational_law.py','sft/physics/generated_empirical_law.py']:get(rel)
p.stdin.close();p.wait();assert p.returncode==0
(w/'analytical2029_source_pin.json').write_text(json.dumps(dict(commit=commit,files=list(items.values()),authority_count=len(env['AUTHORITIES']),source_count=len(analysis['complete_source_manifest'])),indent=2)+'\n');print('Pinned',len(items),'files;',len(analysis['complete_source_manifest']),'source artifacts',flush=True)
