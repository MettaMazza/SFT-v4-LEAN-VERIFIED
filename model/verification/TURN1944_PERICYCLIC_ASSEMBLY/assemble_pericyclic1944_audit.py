from pathlib import Path
import json,re,hashlib
w=Path('work');r=w/'turn1064_recovery';H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
core=json.loads((r/'verification/TURN1940_PERICYCLIC_CORE/CORE_STATUS.json').read_text());sources=dict(core['lean_source_sha256']);names=re.findall(r'^#print axioms (\S+)',(w/'PericyclicAudit1940.lean').read_text(),re.M)
inventory={x['name']:x for x in json.loads((w/'pericyclic1940_environment_inventory.json').read_text())};assert all(inventory[n]['axioms']==[] for n in names)
receipts=['pericyclic1941_grammar_audit_report.json','pericyclic1941_evidence_audit_report.json','pericyclic1941_source_audit_report.json','pericyclic1942_analysis_audit_report.json','pericyclic1943_validation_audit_report.json']
for f in receipts:
 d=json.loads((w/f).read_text());assert d['status']=='PASS';names+=d['declarations']
 for rel,h in d['source_sha256'].items():sources[rel if rel.startswith('SFT/')else 'SFT/Chemistry/'+rel+'.lean']=h
assert len(names)==len(set(names))
for rel,h in sources.items():assert H(r/rel)==h,rel
actual=[]
for rel in sources:
 s=(r/rel).read_text();ns=re.search(r'^namespace (\S+)',s,re.M)[1];actual +=[ns+'.'+n for n in re.findall(r'^(?:def|theorem) (\w+)',s,re.M)]
assert set(actual)==set(names),(set(actual)-set(names),set(names)-set(actual))
out={'status':'PASS','method':'Assemble retained successful kernel audits; verify every current native source hash and exact public definition/theorem inventory without re-elaboration.','declarations':names,'count':len(names),'axiom_dependencies':[],'source_sha256':sources,'kernel_witness_equality':'SFT.Chemistry.PericyclicWitnesses.originalTenWitnesses','retained_reports':{f:H(w/f)for f in receipts},'core_environment_inventory':H(w/'pericyclic1940_environment_inventory.json'),'unused_generated_auxiliaries':core['unused_generated_auxiliaries_with_axioms']}
(w/'pericyclic1944_full_audit_report.json').write_text(json.dumps(out,indent=2)+'\n');print('PASS retained current-source audit:',len(names),'declarations in',len(sources),'modules')
