from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','placeboempirical2131_spec.json').replace('FreePhase','PlaceboFamilyEntry').replace('work/freephase_witness883.txt','work/placeboempirical_witness2131.txt').replace("['dispersionCheck','routeCheck']","['familyCheck','exclusionCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','PlaceboFamilyEntry')",".replace('SpatialStability','PlaceboFamily')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/Medicine').replace('SFT.Physics','SFT.Medicine'); exec(compile(s,'placeboempirical2131','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/Medicine/PlaceboFamilyEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "medicine"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/Medicine').replace('SFT.Chemistry','SFT.Medicine').replace('ConjugatedSupport','PlaceboFamilyEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['carrier','relation','boundary','records','enumeration','target','outcomes','extension']");exec(s,{})
s=(w/'build_placeboempirical2131_source.py').read_text().replace("['PlaceboFamilySource']","['PlaceboFamilyEntryWitnesses','PlaceboFamilyEntryGrammar','PlaceboFamilyEntryControls','PlaceboFamilyEntryEvidence']");(w/'build_placeboempirical2131_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')

p=r/"SFT/Medicine/PlaceboFamilyEntryEvidence.lean"
p.write_text(p.read_text().replace(".formal", ".empirical"))

p=r/'SFT/Medicine/PlaceboFamilyEntryGrammar.lean'
p.write_text(p.read_text().replace('import SFT.Medicine.PlaceboFamily\n','import SFT.Medicine.PlaceboFamilySource\n'))
