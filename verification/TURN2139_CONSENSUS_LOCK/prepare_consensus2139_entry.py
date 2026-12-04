from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','consensus2139_spec.json').replace('FreePhase','ConsensusPolarizationLockEntry').replace('work/freephase_witness883.txt','work/consensus_witness2139.txt').replace("['dispersionCheck','routeCheck']","['imageCheck','distinctionCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','ConsensusPolarizationLockEntry')",".replace('SpatialStability','ConsensusPolarizationLock')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/SocialCollectiveSystems').replace('SFT.Physics','SFT.SocialCollectiveSystems'); exec(compile(s,'consensus2139','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/SocialCollectiveSystems/ConsensusPolarizationLockEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "social_collective"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/SocialCollectiveSystems').replace('SFT.Chemistry','SFT.SocialCollectiveSystems').replace('ConjugatedSupport','ConsensusPolarizationLockEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['carrier','relation','context','records','enumeration','target','outcomes','extension']");exec(s,{})
s=(w/'build_consensus2139.py').read_text().replace("['ConsensusPolarizationLock']","['ConsensusPolarizationLockEntryWitnesses','ConsensusPolarizationLockEntryGrammar','ConsensusPolarizationLockEntryControls','ConsensusPolarizationLockEntryEvidence']");(w/'build_consensus2139_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')
