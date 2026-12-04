from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','beatprotocol2144_spec.json').replace('FreePhase','VacuumBeatProtocolEntry').replace('work/freephase_witness883.txt','work/beatprotocol_witness2144.txt').replace("['dispersionCheck','routeCheck']","['outwardCheck','restorationCheck','stopCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','VacuumBeatProtocolEntry')",".replace('SpatialStability','VacuumBeatProtocol')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/EngineeringTranslation').replace('SFT.Physics','SFT.EngineeringTranslation'); exec(compile(s,'beatprotocol2144','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/EngineeringTranslation/VacuumBeatProtocolEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "engineering_translation"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/EngineeringTranslation').replace('SFT.Chemistry','SFT.EngineeringTranslation').replace('ConjugatedSupport','VacuumBeatProtocolEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['authority','relation','record','controls','outcomes','safety','measurement','extension']");exec(s,{})
s=(w/'build_beatprotocol2144.py').read_text().replace("['PositiveProtocolLedger','VacuumBeatProtocol']","['VacuumBeatProtocolEntryWitnesses','VacuumBeatProtocolEntryGrammar','VacuumBeatProtocolEntryControls','VacuumBeatProtocolEntryEvidence']");(w/'build_beatprotocol2144_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')

p=r/'SFT/EngineeringTranslation/VacuumBeatProtocolEntryControls.lean';p.write_text(p.read_text().replace('{ survivor with carrier := .rejected }','{ survivor with authority := .rejected }'))
