from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','ignition2121_spec.json').replace('FreePhase','AutocatalyticIgnitionEntry').replace('work/freephase_witness883.txt','work/ignition_witness2121.txt').replace("['dispersionCheck','routeCheck']","['fiveRoleCheck','belowCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','AutocatalyticIgnitionEntry')",".replace('SpatialStability','AutocatalyticIgnition')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/Biology').replace('SFT.Physics','SFT.Biology'); exec(compile(s,'ignition2121','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/Biology/AutocatalyticIgnitionEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "biology"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/Biology').replace('SFT.Chemistry','SFT.Biology').replace('ConjugatedSupport','AutocatalyticIgnitionEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['carrier','relation','conditions','enumeration','observation','record','absence','extension']");exec(s,{})
s=(w/'build_ignition2121.py').read_text().replace("['AutocatalyticIgnition']","['AutocatalyticIgnitionEntryWitnesses','AutocatalyticIgnitionEntryGrammar','AutocatalyticIgnitionEntryControls','AutocatalyticIgnitionEntryEvidence']");(w/'build_ignition2121_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')
