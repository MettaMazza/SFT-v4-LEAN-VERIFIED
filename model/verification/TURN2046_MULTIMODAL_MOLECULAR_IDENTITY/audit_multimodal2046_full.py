from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery';hashes={};decls=[]
for m,t in [('MultimodalMolecularIdentityGrammar',2045),('MultimodalMolecularIdentityEvidence',2045),('MultimodalMolecularIdentityAnalysis',2045),('MultimodalMolecularIdentityExperiment',2045),('MultimodalMolecularIdentityValidation',2045)]:
 a=json.loads((w/f'{m}{t}_audit.json').read_text());assert a['status']=='PASS' and a['axiom_dependencies']==[];assert hashlib.sha256((r/a['module']).read_bytes()).hexdigest()==a['sha256'];hashes[a['module']]=a['sha256'];decls += ['SFT.Chemistry.'+m+'.'+n for n in a['declarations']]
for file,log,mods in [('massvector1310_full_audit_report.json','massvector1310_entry_audit.log',['MassIsotopeFragmentAnalysis']),('xray1163_full_audit_report.json','xray1163_interfaces_audit.log',['XrayDiffractionAnalysis','XrayDiffractionJSON'])]:
 a=json.loads((w/file).read_text());assert a['status']=='PASS';text=(w/log).read_text()
 for mod in mods:
  rel='SFT/Chemistry/'+mod+'.lean';h=hashlib.sha256((r/rel).read_bytes()).hexdigest();assert h==a['source_sha256'][rel];hashes[rel]=h
  for n in a['declarations']:
   if n.startswith('SFT.Chemistry.'+mod+'.'):
    assert "'"+n+"' does not depend on any axioms" in text;decls.append(n)
assert len(decls)==len(set(decls))==154
(w/'multimodal2046_full_audit_report.json').write_text(json.dumps(dict(status='PASS',declarations=decls,count=len(decls),source_sha256=hashes,axioms=[],new_declarations=117,reused_declarations=37),indent=2)+'\n');print('PASS154declarations:117new/37reused;emptyaxioms')
