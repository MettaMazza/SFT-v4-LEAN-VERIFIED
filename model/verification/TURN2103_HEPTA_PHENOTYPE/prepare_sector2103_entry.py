from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','sector2103_spec.json').replace('FreePhase','HeptaPhenotypeEntry').replace('work/freephase_witness883.txt','work/sector_witness2103.txt').replace("['dispersionCheck','routeCheck']","['countsCheck', 'neutralPairsCheck', 'carrierCheck', 'neutralFibreCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
# The generated grammar reuses the actual cavity core, not a new carrier.
s=s.replace(".replace('SpatialStability','HeptaPhenotypeEntry')",".replace('SpatialStability','HeptaPhenotype')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); exec(compile(s,'sector2103','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/Physics/HeptaPhenotypeEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));p.write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/Physics').replace('ConjugatedSupport','HeptaPhenotypeEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['predecessor','sector','relation','carrier','confinement','inventory','measurement','extension']");exec(s,{})
s=(w/'build_sector2103_core.py').read_text().replace("['HeptaPhenotype']","['HeptaPhenotypeEntryWitnesses','HeptaPhenotypeEntryGrammar','HeptaPhenotypeEntryControls','HeptaPhenotypeEntryEvidence']");(w/'build_sector2103_entry.py').write_text(s)
print('Staged exact structural Physics grammar, witnesses, controls and evidence')

p=r/"SFT/Physics/HeptaPhenotypeEntryGrammar.lean";p.write_text(p.read_text().replace("set_option maxRecDepth 20000","set_option maxRecDepth 20000\nset_option maxHeartbeats 20000000"))
