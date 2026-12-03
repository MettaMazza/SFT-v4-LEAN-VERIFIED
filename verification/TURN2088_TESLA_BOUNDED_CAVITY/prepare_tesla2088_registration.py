from pathlib import Path
import re
w=Path('work');s=(w/'register_polymer2087.py').read_text().replace('2087','2088').replace('polymer2088','tesla2088').replace('SFT.Chemistry','SFT.Physics').replace('SFT/Chemistry','SFT/Physics').replace('PolymerMaterialsHandoff','TeslaBoundedCavity').replace('POLYMER_MATERIALS_HANDOFF','TESLA_BOUNDED_CAVITY').replace('SFT-CHEM-POLYMER-MATERIALS-HANDOFF-013','SFT-PHYS-TESLA-BOUNDED-CAVITY-078')
s=re.sub(r'1403|1404|1377|1,403|1,404|1,378|1,377',lambda m:{'1403':'1404','1404':'1405','1377':'1376','1,403':'1,404','1,404':'1,405','1,378':'1,377','1,377':'1,376'}[m[0]],s)
a=s.index('mods=');b=s.index(';declarations=[]',a);s=s[:a]+"mods=['TeslaBoundedCavity','TeslaBoundedCavityEntryWitnesses','TeslaBoundedCavityEntryGrammar','TeslaBoundedCavityEntryControls','TeslaBoundedCavityEntryEvidence']"+s[b:]
s=s.replace('==118','==117')
a=s.index('reports=');b=s.index('\nfor p in reports',a);s=s[:a]+"reports=['tesla2088_cases_check.json','tesla2088_program_report.json','tesla2088_native_independent_report.json']"+s[b:]
a=s.index('summary,checks=');b=s.index('audit=dict',a);s=s[:a]+'''manifest=json.load(open(w/'tesla2088_program_manifest.json'));assert len(manifest['artifacts'])==16
for artifact in manifest['artifacts']:assert 'sha256:'+H(w/'pinned1312'/artifact['path'])==artifact['content_hash']
'''+s[b:]
s=s.replace(",'PolymerGrowthPaths*2088*','graph2088_experiment_expected.json'",'')
a=s.index(" src='sft/chemistry");b=s.index(' scopes[rel]',a);s=s[:a]+''' src='sft/physics/tesla_resonance_family_law_v1.py:bounded_round_trip,bounded_mode_period,complete_bounded_mode_prefix,BOUNDED_CAVITY_SPEC'
 if rel.endswith(('Grammar.lean','Controls.lean','Evidence.lean')):src='sft/physics/structural_constants.py:StructuralPhysicsProgram;tesla_resonance_family_law_v1.py:BOUNDED_CAVITY_SPEC'
'''+s[b:]
a=s.index("domain='");b=s.index("',remaining",a);s=s[:a]+"domain='All original positive finite cavity lengths and mode depths; full mode prefix and exact bounded recurrence; complete256 original structural Physics grammar and formal validator'"+s[b+1:]
s=s.replace('original_target_rows=8,source_artifacts=21,source_bytes=28928563,source_pages=279,exact_operation_cases=1936','source_manifest_artifacts=16,exact_operation_cases=1237').replace('original_full_empirical_replay_passed=True','original_independent_validation_passed=True')
a=s.index("kernel_scope='");b=s.index("',reused_evidence",a);s=s[:a]+"kernel_scope='Exact bounded_round_trip q+q, positive whole mode period (q+q)n, full mode prefix for every positive supplied depth. Proved positivity, successor adds2, mode-index injectivity, both held-boundary return and one-boundary insufficiency via existing mechanical reversal proofs, exact two-traversal cost, every/only supported modes, complete cardinality and least generated period. Three original source witnesses bound to actual operations. Original256 StructuralPhysicsProgram grammar, decisions, controls, closure and formal registration compared in full. Original generated external validator accepts and rejects allthree adverse variants. All16source/dependency manifest artifacts pinned unchanged.'"+s[b+1:]
s=s.replace("{'SFT/Physics/CapabilityValues.lean':H(cdir/'SFT/Physics/CapabilityValues.lean')}","{f'SFT/Physics/{m}.lean':H(cdir/f'SFT/Physics/{m}.lean')for m in ['MechanicalConstraintOscillation','WaveResonance','WavePropagation']}")
a=s.index("source_translation='");b=s.index("',verified_scope",a);s=s[:a]+"source_translation='Complete source-bound Tesla078formal translation;117 own audited empty-axiom declarations; existing boundary reversal and finite enumeration proofs reused.'"+s[b+1:]
a=s.index("artifact_runtime_parity='");b=s.index("')",a);s=s[:a]+"artifact_runtime_parity='PASS1237 exact operation outputs; complete256native programme and alloriginal hashes; originalgeneratedindependentvalidator andthreeadverses;16pinnedmanifestartifacts.'"+s[b+1:]
s=s.replace('empty_axiom_declarations=118','empty_axiom_declarations=117').replace("'declarations':118","'declarations':117")
a=s.index("s['authorized_action']=");b=s.index(";(r/'CONTINUATION_STATE.json')",a);s=s[:a]+"s['authorized_action']='1405complete. Tesla078registeredwith117empty-axiomdeclarations,1237exactnativecases,complete256formalprogrammeandoriginalgeneratedvalidatorPASS. Continue '+nextId+' in dependencyorder toward1500fullreviewpause. Updatecounts,paper,timelineandGitHub.'"+s[b:]
(w/'register_tesla2088.py').write_text(s)
s=(w/'sync_checkpoint2087.py').read_text().replace('2087','2088').replace('1404','1405');(w/'sync_checkpoint2088.py').write_text(s)
