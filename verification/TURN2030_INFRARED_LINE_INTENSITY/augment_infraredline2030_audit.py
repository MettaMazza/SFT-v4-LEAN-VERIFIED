from pathlib import Path
import json,hashlib
w=Path('work');r=w/'turn1064_recovery';p=w/'infraredline2030_full_audit_report.json';a=json.loads(p.read_text());old=set(a['declarations']);reused=[]
for file,log,mods in [('massvector1310_full_audit_report.json','massvector1310_entry_audit.log',['MassIsotopeFragmentAnalysis']),('xray1163_full_audit_report.json','xray1163_interfaces_audit.log',['XrayDiffractionAnalysis','XrayDiffractionJSON'])]:
 b=json.loads((w/file).read_text());assert b['status']=='PASS';text=(w/log).read_text()
 for mod in mods:
  rel='SFT/Chemistry/'+mod+'.lean';assert hashlib.sha256((r/rel).read_bytes()).hexdigest()==b['source_sha256'][rel]
  for n in b['declarations']:
   if n.startswith('SFT.Chemistry.'+mod+'.'):
    assert "'"+n+"' does not depend on any axioms" in text,n
    if n not in old:reused.append(n);old.add(n)
a['declarations']+=reused;a['count']=len(a['declarations']);a['reused_declarations']=len(reused);a['scope']='117 new declarations plus hash-matched retained audited shared declarations';p.write_text(json.dumps(a,indent=2)+'\n');print('Audited',a['count'],'including',len(reused),'reused')
