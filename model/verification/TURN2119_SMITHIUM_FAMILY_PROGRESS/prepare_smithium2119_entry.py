from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','smithium2119_spec.json').replace('FreePhase','SmithiumFamilyObservationEntry').replace('work/freephase_witness883.txt','work/smithium_witness2119.txt').replace("['dispersionCheck','routeCheck']","['familyCheck','standingCheck','noFabricationCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','SmithiumFamilyObservationEntry')",".replace('SpatialStability','SmithiumFamilyObservation')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/Chemistry').replace('SFT.Physics','SFT.Chemistry'); exec(compile(s,'smithium2119','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/Chemistry/SmithiumFamilyObservationEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('with carrier :=','with coordinate :=').replace('branch := "physics"','branch := "chemistry"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','SmithiumFamilyObservationEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['coordinate','conservation','relation','enumeration','measurement','record','absence','extension']");exec(s,{})
s=(w/'build_smithium2119.py').read_text().replace("['SmithiumFamilyObservation']","['SmithiumFamilyObservationEntryWitnesses','SmithiumFamilyObservationEntryGrammar','SmithiumFamilyObservationEntryControls','SmithiumFamilyObservationEntryEvidence']");(w/'build_smithium2119_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')

p=r/'SFT/Chemistry/SmithiumFamilyObservationEntryEvidence.lean';p.write_text(p.read_text().replace('evidenceMode := .formal','evidenceMode := .empirical').replace('provenance := [.forwardForcing]','provenance := [.observationalDerivation]'))
