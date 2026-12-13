from pathlib import Path as P
import html,json,os
from urllib.parse import quote
os.chdir(P(__file__).resolve().parent)
e=html.escape
read=lambda p:json.loads(P(p).read_text())
cases=read('cases.json')
findings=read('findings.json')
r=read('receipts.json')['claims']
h=read('history.json')
updates={'A4 A6':'Phase.lean Network.lean network.log','A8 A9':'Temporal.lean RationalCheck.lean phase-comparison.json temporal.log','A1 A2 A3 A5 B1 B9 B10':'HostIdentity.lean host.log','A1':'Census.lean census.log','A7 B8':'Retrieval.lean retrieval.log','A10':'Nested.lean nested.log','B3 B4':'Coupling.lean coupling.log','A11 A12 B7':'Cycles.lean cycles.log Vacuum.lean VacuumProgram.lean VacuumValidation.lean vacuum-comparison.json'}
def link(p):return '<a href="'+quote(p)+'">'+e(P(p).name)+'</a>'
s='''<!doctype html><meta charset=utf-8><title>SFT historical fidelity</title><style>body{max-width:880px;margin:4% auto;padding:1em;font:17px/1.55 system-ui;color:#142942}summary,a{color:#00645c;cursor:pointer}pre{white-space:pre-wrap;overflow-wrap:anywhere;font:15px/1.55 system-ui}section{border-top:1px solid #aaa;margin-top:2em}h1,h2{line-height:1.2}</style><h1>SFT historical fidelity investigation</h1><p>6 December 2026 · Open investigation · 41 allegations</p>'''
s+='<p><b>Current findings.</b> The earliest 60 exhibits fall outside both ledger commit trees by file identity. Nine later exhibits survive exactly. All five receipt discrepancies have documented explanations. The new Lean checks preserve successful examples and identify limitations in several universal statements. Individual attribution and complete historical reconciliation remain open.</p>'
s+=' '.join('<a href="#'+x['id']+'">'+x['id']+'</a>' for x in cases)
s+='<h2>Source versions</h2>'
for name,group in read('lineage.json').items():
 for role in ['audit','ledger']:
  t=group[role]
  s+='<p>'+e(name+' label in the '+role)+' · <a href="'+e(t['url'])+'">'+e(t['url'].split('/')[-3]+' at '+t['commit'][:10])+'</a></p>'
s+='<p>Verified publication objects · <a href="https://doi.org/10.5281/zenodo.21024898">Archive</a> · <a href="https://doi.org/10.5281/zenodo.21482731">Main paper</a></p>'
s+='<pre>'+e(P('README.txt').read_text())+'</pre>'
s+=' '.join(link(p) for p in ['history.json','receipts.json','bindings.json','check.sh','proof.sha256','lineage.json','ledger-artifacts.json','readmission.json','provenance.json','vacuum-check.sh','vacuum.sha256','phase-check.sh','phase.sha256','publications.json'])
for x in cases:
 i=x['id']
 s+='<section id="'+i+'"><h2>'+i+' '+e(x['title'])+'</h2><p>'+e(findings.get(i,'Further source comparison remains open.'))+'</p><details><summary>Initial documentary screen</summary><p>'+e(x['assessment'])+'</p></details>'
 for ids,files in updates.items():
  if i in ids.split():s+='<p>Further checks · '+' '.join(link(p) for p in files.split())+'</p>'
 s+='<details><summary>Original allegation</summary><pre>'+e(x['allegation'])+'</pre></details>'
 s+='<p>Source exhibits · '+' · '.join(link('../'+p) for p in x['originals'])+'</p>'
 keys=list(x['candidates'])
 if i in ['A11','A12','B7']:keys+=[k for k in r if k.endswith(('CYCLE-BOUNDARY-097','CYCLE-PROTOCOL-003'))]
 s+='<p>Candidate records require individual comparison. An empty list leaves correspondence unresolved.</p>'
 for k in dict.fromkeys(keys):
  z=r[k]
  s+='<details><summary>'+e(k)+' · Lean '+e(z['lean'])+'</summary>'
  for f in ['registration','certificate','catalogue','receipt_id','alternate']:
   if f in z:s+='<b>'+f.replace('_',' ').capitalize()+'</b><pre>'+e(z[f] if isinstance(z[f],str) else json.dumps(z[f],indent=2,ensure_ascii=False))+'</pre>'
  for event in h.get('claims/'+k+'/registration.json',[]):s+='<p>'+e(event['author_date']+' '+event['commit']+' '+event['subject'])+'</p>'
  s+='</details>'
 s+='</section>'
assert s.count('<section id=')==41
P('Investigation.html').write_text(s)
