from pathlib import Path
import re
w=Path('work');r=w/'turn1064_recovery'
s=(w/'generate_freephase883.py').read_text().replace('freephase883_spec.json','socialfamily2141_spec.json').replace('FreePhase','ExactSocialFamilyEntry').replace('work/freephase_witness883.txt','work/socialfamily_witness2141.txt').replace("['dispersionCheck','routeCheck']","['familyCheck']").replace("Path('work/constants-recovery')","Path('work/turn1064_recovery')")
s=s.replace(".replace('SpatialStability','ExactSocialFamilyEntry')",".replace('SpatialStability','ExactSocialFamily')")
s=s.replace("exec(compile(s,'generate_freephase883','exec'))", "s=s.replace(\"(r/'SFT/Computation/CausalityEvidence.lean').read_text()\",\"Path('/Volumes/One Touch/SFT v4 Full model LEAN/SFT/Computation/CausalityEvidence.lean').read_text()\"); s=s.replace('SFT/Physics','SFT/SocialCollectiveSystems').replace('SFT.Physics','SFT.SocialCollectiveSystems'); exec(compile(s,'socialfamily2141','exec'))")
exec(s,{})
for kind in ['Controls','Evidence']:
 p=r/f'SFT/SocialCollectiveSystems/ExactSocialFamilyEntry{kind}.lean';s='import SFT.Foundation.AdmissionControls\n'+p.read_text();parts=re.split(r'("(?:\\.|[^"\\])*"|--[^\n]*)',s);s=''.join(re.sub(r'\bidentity\b','SFT.Foundation.AdmissionControls.admissionIdentity',x)if i%2==0 else x for i,x in enumerate(parts));s=s.replace('branch := "physics"','branch := "social_collective"');p.write_text(s.replace('set_option maxRecDepth 20000','set_option maxRecDepth 100000\nset_option maxHeartbeats 100000000'))
s=(w/'factor_conjugated1078_grammar.py').read_text().replace('SFT/Chemistry','SFT/SocialCollectiveSystems').replace('SFT.Chemistry','SFT.SocialCollectiveSystems').replace('ConjugatedSupport','ExactSocialFamilyEntry').replace("['carrier','connectivity','fibres','alternation','coverage','propagation','observation','extension']","['carrier','relation','context','records','enumeration','target','outcomes','extension']");exec(s,{})
s=(w/'build_socialfamily2141_source.py').read_text().replace("['ExactSocialFamilySource']","['ExactSocialFamilyEntryWitnesses','ExactSocialFamilyEntryGrammar','ExactSocialFamilyEntryControls','ExactSocialFamilyEntryEvidence']");(w/'build_socialfamily2141_entry.py').write_text(s)
print('Prepared exact synthesis source grammar, witness operations and programme')

p=r/'SFT/SocialCollectiveSystems/ExactSocialFamilyEntryEvidence.lean';p.write_text(p.read_text().replace('.formal','.empirical'))
p=r/'SFT/SocialCollectiveSystems/ExactSocialFamilyEntryGrammar.lean';p.write_text(p.read_text().replace('import SFT.SocialCollectiveSystems.ExactSocialFamily\n','import SFT.SocialCollectiveSystems.ExactSocialFamilySource\n'))
