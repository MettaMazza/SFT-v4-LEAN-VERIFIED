from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','sector2106_spec.json').replace('FreePhase','CategoryCleanCensusEntry').replace('work/freephase_witness883.txt','work/sector_witness2106.txt').replace("['dispersionCheck','routeCheck']","['sectorCheck', 'fermionCheck', 'smithionCheck', 'totalCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
# The generated grammar reuses the actual cavity core, not a new carrier.
s=s.replace(".replace('SpatialStability','CategoryCleanCensusEntry')",".replace('SpatialStability','CategoryCleanParticleCensus')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); exec(compile(s,'sector2106','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/Physics/CategoryCleanCensusEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));p.write_text(s)
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/Physics').replace('ConjugatedSupport','CategoryCleanCensusEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['predecessor','sector','relation','carrier','confinement','inventory','measurement','extension']");exec(s,{})
s=(w/'build_sector2106_core.py').read_text().replace("['CategoryCleanParticleCensus']","['CategoryCleanCensusEntryWitnesses','CategoryCleanCensusEntryGrammar','CategoryCleanCensusEntryControls','CategoryCleanCensusEntryEvidence']");(w/'build_sector2106_entry.py').write_text(s)
print('Staged exact structural Physics grammar, witnesses, controls and evidence')

p=r/"SFT/Physics/CategoryCleanCensusEntryGrammar.lean";p.write_text(p.read_text().replace("set_option maxRecDepth 20000","set_option maxRecDepth 20000\nset_option maxHeartbeats 20000000"))
