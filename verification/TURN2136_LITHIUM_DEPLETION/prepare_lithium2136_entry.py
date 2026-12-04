from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','lithium2136_spec.json').replace('FreePhase','LithiumDepletionEntry').replace('work/freephase_witness883.txt','work/lithium_witness2136.txt').replace("['dispersionCheck','routeCheck']","['halfCheck','restoreCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','LithiumDepletionEntry')",".replace('SpatialStability','LithiumDepletion')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/AstronomyCosmology').replace('SFT.Physics','SFT.AstronomyCosmology'); exec(compile(s,'lithium2136','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/AstronomyCosmology/LithiumDepletionEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "astronomy_cosmology"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/AstronomyCosmology').replace('SFT.Chemistry','SFT.AstronomyCosmology').replace('ConjugatedSupport','LithiumDepletionEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['carrier','relation','scope','records','enumeration','target','outcomes','extension']");exec(s,{})
s=(w/'build_lithium2136.py').read_text().replace("['LithiumDepletion']","['LithiumDepletionEntryWitnesses','LithiumDepletionEntryGrammar','LithiumDepletionEntryControls','LithiumDepletionEntryEvidence']");(w/'build_lithium2136_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')
