from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','smithium2112_spec.json').replace('FreePhase','SmithiumSynthesisEntry').replace('work/freephase_witness883.txt','work/smithium_witness2112.txt').replace("['dispersionCheck','routeCheck']","['cardinalityCheck','firstCheck','lastCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','SmithiumSynthesisEntry')",".replace('SpatialStability','SmithiumSynthesisConservation')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/Chemistry').replace('SFT.Physics','SFT.Chemistry'); exec(compile(s,'smithium2112','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/Chemistry/SmithiumSynthesisEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('with carrier :=','with coordinate :=').replace('branch := "physics"','branch := "chemistry"');p.write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('ConjugatedSupport','SmithiumSynthesisEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['coordinate','conservation','relation','enumeration','measurement','record','absence','extension']");exec(s,{})
s=(w/'build_smithium2112.py').read_text().replace("['SmithiumSynthesisConservation']","['SmithiumSynthesisEntryWitnesses','SmithiumSynthesisEntryGrammar','SmithiumSynthesisEntryControls','SmithiumSynthesisEntryEvidence']");(w/'build_smithium2112_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')
