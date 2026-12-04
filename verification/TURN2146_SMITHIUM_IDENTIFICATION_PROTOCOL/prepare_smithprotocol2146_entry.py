from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','smithprotocol2146_spec.json').replace('FreePhase','SmithiumIdentificationProtocolEntry').replace('work/freephase_witness883.txt','work/smithprotocol_witness2146.txt').replace("['dispersionCheck','routeCheck']","['coordinateCheck','identityCheck','statusCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','SmithiumIdentificationProtocolEntry')",".replace('SpatialStability','SmithiumIdentificationProtocol')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/EngineeringTranslation').replace('SFT.Physics','SFT.EngineeringTranslation'); exec(compile(s,'smithprotocol2146','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/EngineeringTranslation/SmithiumIdentificationProtocolEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "engineering_translation"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/EngineeringTranslation').replace('SFT.Chemistry','SFT.EngineeringTranslation').replace('ConjugatedSupport','SmithiumIdentificationProtocolEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['authority','relation','record','controls','outcomes','safety','measurement','extension']");exec(s,{})
s=(w/'build_smithprotocol2146.py').read_text().replace("['SmithiumIdentificationProtocol']","['SmithiumIdentificationProtocolEntryWitnesses','SmithiumIdentificationProtocolEntryGrammar','SmithiumIdentificationProtocolEntryControls','SmithiumIdentificationProtocolEntryEvidence']");(w/'build_smithprotocol2146_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')

p=r/'SFT/EngineeringTranslation/SmithiumIdentificationProtocolEntryControls.lean';p.write_text(p.read_text().replace('{ survivor with carrier := .rejected }','{ survivor with authority := .rejected }'))
