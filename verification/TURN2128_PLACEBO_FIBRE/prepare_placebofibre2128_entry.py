from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','placebofibre2128_spec.json').replace('FreePhase','PlaceboExpectationFibreEntry').replace('work/freephase_witness883.txt','work/placebofibre_witness2128.txt').replace("['dispersionCheck','routeCheck']","['imagesCheck','wholeCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','PlaceboExpectationFibreEntry')",".replace('SpatialStability','PlaceboExpectationFibre')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/Medicine').replace('SFT.Physics','SFT.Medicine'); exec(compile(s,'placebofibre2128','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/Medicine/PlaceboExpectationFibreEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "medicine"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/Medicine').replace('SFT.Chemistry','SFT.Medicine').replace('ConjugatedSupport','PlaceboExpectationFibreEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['carrier','relation','boundary','records','enumeration','target','outcomes','extension']");exec(s,{})
s=(w/'build_placebofibre2128.py').read_text().replace("['PlaceboExpectationFibre']","['PlaceboExpectationFibreEntryWitnesses','PlaceboExpectationFibreEntryGrammar','PlaceboExpectationFibreEntryControls','PlaceboExpectationFibreEntryEvidence']");(w/'build_placebofibre2128_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')
