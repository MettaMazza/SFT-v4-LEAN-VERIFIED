from pathlib import Path
import ast,subprocess,hashlib,json
w=Path('work');stage=w/'pinned1312';repo='/Volumes/One Touch/ernos-labs-sft-platform';pin='76f1b34e9e9682989adcbb088797b4ae4ce4fcf1';manifest={}
def fetch(rel,expected=None):
 p=stage/rel
 if not p.exists() or (expected and 'sha256:'+hashlib.sha256(p.read_bytes()).hexdigest()!=expected):
  b=subprocess.check_output(['git','-C',repo,'show',pin+':'+rel]);p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(b)
 h='sha256:'+hashlib.sha256(p.read_bytes()).hexdigest()
 if expected:assert h==expected,(rel,h,expected)
 manifest[rel]={'path':rel,'sha256':h,'bytes':p.stat().st_size};return p
batch=fetch('sft/chemistry/polymer_chemistry_batch_v1.py');tree=ast.parse(batch.read_text());constants={}
for node in tree.body:
 if isinstance(node,ast.Assign):
  name=node.targets[0].id if isinstance(node.targets[0],ast.Name) else ''
  if name in ('ANALYSIS_PATH','ANALYSIS_HASH','IDENTITY_HASHES'): constants[name]=ast.literal_eval(node.value)
  if name=='AUTHORITIES':
   for pair in node.value.elts:
    path,expected=[constants[e.id] if isinstance(e,ast.Name) else ast.literal_eval(e) for e in pair.elts];fetch(path,expected)
for n,h in constants['IDENTITY_HASHES'].items():fetch(f'experiments/external_sources/chemistry/poly_{n}_target_identities_v1.json',h)
a=json.loads((stage/constants['ANALYSIS_PATH']).read_text())
(w/'polymer2075_analysis_shape.json').write_text(json.dumps({k: (list(v)[:5] if isinstance(v,dict) else v[:2] if isinstance(v,list) else v) for k,v in a.items()},indent=2)+'\n')
for row in a['complete_source_manifest']:
 if row.get('status') in ('captured','preserved_existing_immutable_artifact'):
  fetch(row['path'],row['sha256'])
(w/'polymer2075_source_pin.json').write_text(json.dumps({'commit':pin,'files':list(manifest.values())},indent=2)+'\n')
print('PASS',len(manifest),'pinned authorities/identities')
