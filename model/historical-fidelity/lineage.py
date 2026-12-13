import json,hashlib,os,subprocess
from pathlib import Path as P
os.chdir(P(__file__).resolve().parent)
root=P('../publication/emergency/riemann-comparison')
pins=json.loads((root/'ORIGINAL_SNAPSHOT_INPUTS.json').read_text())
cases=json.loads(P('cases.json').read_text())
rev=json.loads(P('bindings.json').read_text())['v3']
ledger=json.loads(subprocess.check_output(['git','-C','../../ernos-labs-sft-platform','show',rev+':prior-work-ledger/manifest.json'],stderr=subprocess.DEVNULL))
out={}
def get(url):
 return json.loads(subprocess.check_output(['curl','-fLsS','--retry','2','--max-time','90',url]))
for i,(name,pin) in enumerate(pins.items(),1):
 base=ledger['entries'][i-1]
 url=base['repository_url'].replace('github.com','api.github.com/repos')
 item=out[name]={}
 for role,ref in [('ledger',base['commit']),('audit',pin['pin'])]:
  file=P('lineage')/(name+'-'+role+'.json')
  if not file.exists():
   endpoint=url if role=='ledger' else 'https://api.github.com/repos/MettaMazza/'+name
   commit=get(endpoint+'/commits/'+ref)
   assert commit['sha'].startswith(ref)
   tree=get(endpoint+'/git/trees/'+commit['commit']['tree']['sha']+'?recursive=1')
   assert not tree['truncated'] and tree['sha']==commit['commit']['tree']['sha']
   blobs={x['path']:x['sha'] for x in tree['tree'] if x['type']=='blob'}
   file.write_text(json.dumps(dict(commit=commit['sha'],date=commit['commit']['committer']['date'],url=commit['html_url'],tree=tree['sha'],blobs=blobs),indent=2))
  data=json.loads(file.read_text());item[role]=data
 a=item['audit']['blobs'];b=item['ledger']['blobs']
 for x in pin['files']:
  raw=(root/'original-snapshots'/name/x['path']).read_bytes()
  assert len(raw)==x['size'] and hashlib.sha1(b'blob '+str(len(raw)).encode()+b'\0'+raw).hexdigest()==x['sha']==a[x['path']]
 cited={p.split('/'+name+'/')[1] for c in cases for p in c['originals'] if '/'+name+'/' in p}
 def status(path):
  if b.get(path)==a[path]:return 'identical'
  if a[path] in b.values():return 'same bytes elsewhere'
  return 'different bytes' if path in b else 'absent at ledger pin'
 item['cited']={path:status(path) for path in sorted(cited)}
 item['snapshot_files_verified']=len(pin['files'])
 for role in ['ledger','audit']:item[role]['blob_count']=len(item[role].pop('blobs'))
 from collections import Counter
 print(name,item['ledger'],item['audit'],Counter(item['cited'].values()),flush=True)
trees={n:json.loads(P('lineage/'+n+'-ledger.json').read_text()) for n in pins}
for name,item in out.items():
 audit=json.loads(P('lineage/'+name+'-audit.json').read_text())['blobs']
 item['all_ledger_matches']={path:{n:[q for q,h in tree['blobs'].items() if h==audit[path]] for n,tree in trees.items()} for path in item.pop('cited')}
 print(name,Counter(tuple(n for n,v in matches.items() if v) for matches in item['all_ledger_matches'].values()),flush=True)
P('lineage.json').write_text(json.dumps(out,indent=2)+'\n')
verified={}
for i,(name,tree) in enumerate(trees.items()):
 for art in ledger['entries'][i]['artifacts']:
  path=art['path'];sha=tree['blobs'][path]
  local=root/'original-snapshots'/'SFT-v2'/path
  data=local.read_bytes() if local.exists() else b''
  if hashlib.sha256(data).hexdigest()!=art['sha256']:
   url=tree['url'].replace('github.com','raw.githubusercontent.com').replace('/commit/','/')+'/'+path
   data=subprocess.check_output(['curl','-fLsS','--retry','2','--max-time','60',url])
  assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==sha
  assert hashlib.sha256(data).hexdigest()==art['sha256']
  verified[name+'/'+path]=dict(commit=tree['commit'],blob=sha,sha256=art['sha256'])
P('ledger-artifacts.json').write_text(json.dumps(verified,indent=2)+'\n')
