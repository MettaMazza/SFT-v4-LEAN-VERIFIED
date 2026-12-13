from pathlib import Path
import ast
w=Path('work');s=(w/'register_nmr2021.py').read_text()
s=s.replace('nmr2021','nmrcoupling2023').replace('nmr2019','nmrcoupling2023').replace('NMRChemicalShift','NMRSpinCoupling').replace('SFT-CHEM-NMR-CHEMICAL-SHIFT-006','SFT-CHEM-NMR-SPIN-COUPLING-007').replace('TURN2021_NMR_CHEMICAL_SHIFT','TURN2023_NMR_SPIN_COUPLING').replace('TURN2021','TURN2023').replace('== 1363','== 1364').replace('==304','==440').replace("==9","==10").replace('nmrcoupling2023_core','nmrcoupling2022_core')
s=s.replace('nmrcoupling2023_translation_report','nmr2021_translation_report').replace('nmrcoupling2023_surface_report','nmr2021_surface_report')
a=s.index(';scopes=')+1;b=s.index('\noldNames=',a)
scopes={
'NMRSpinCoupling':('sft/chemistry/nmr_spin_coupling_law_v1.py:NMRScalarCouplingRecord,complete_coupling_vector,site_swap_preserves_coupling,OPERATIONAL_WITNESSES','Original nine-field record, five label families, distinct sites, three spin hands, positive or absent magnitude/uncertainty, unordered pair/path/spin duplicate key, common molecular condition, explicit site-swap checks and eight witnesses.'),
'NMRSpinCouplingGrammar':('sft/chemistry/nmr_spin_coupling_law_v1.py:DIMENSIONS','Original eight binary axes, complete256alternatives and original decisions.'),
'NMRSpinCouplingEvidence':('sft/chemistry/nmr_family_batch_v1.py:COUPLING_SPEC;generated_observational_law.py','Original registration, dependencies, closure and controls; witnesses bound to native coupling core.'),
'NMRSpinCouplingAnalysis':('sft/chemistry/nmr_family_validation_v1.py:exact_analysis COUPLING_SPEC branch','Original643rows,tenlists,395/248orientations,ten two-bond codes,ten saveframe counts,fullsignedrange,error/boundcustody,conditions and fourteen-field summary with omission control.'),
'NMRSpinCouplingExperiment':('sft/chemistry/generated_law.py:prediction_program_document;generated_observational_law.py:observational_experiment_registration_record','Original four-instruction prediction, sixteen-field registration and spec guards with native witnesses.'),
'NMRSpinCouplingValidation':('sft/chemistry/nmr_family_validation_v1.py:_Validator.validate,CouplingValidator','Original twelve-field four-message empirical result, three-item comparison identity, target custody, isolation and source-status disclosure.'),
'NMRSourceLoops':('sft/chemistry/nmr_family_validation_v1.py:independently_read_loop','Reused exact original STAR reconstruction; all five raw vectors retained.'),
'NMRExactTranslations':('sft/chemistry/nmr_family_validation_v1.py:assert_exact_translations','Reused complete signed, absent and external-zero inscription checks.'),
'NMRSourceSurface':('sft/chemistry/nmr_family_validation_v1.py:source_surface','Reused ten sources,24PDFpages,fiveHTMLdocuments and complete raw byte/text identities.'),
'NMRChemicalShiftAnalysis':('sft/chemistry/nmr_family_validation_v1.py:exact_analysis common prefix','Reused sourcePrefix only:all26authorities,full result identity,all five rebuilt vectors,exactinscriptions and IUPAC identity. The coupling branch remains NMRSpinCouplingAnalysis.')}
s=s[:a]+'scopes='+repr(scopes)+s[b:]
s=s.replace("corr['modules']=[row", "existingModules={row.get('lean_module')for row in corr['modules']}\nnewAuditNames=[name for name in auditNames if '/'.join(name.split('.')[:-1])+'.lean' not in existingModules]\ncorr['modules']=[row")
s=s.replace("old['axiom_free_audited_definitions_and_theorems']+len(auditNames)","old['axiom_free_audited_definitions_and_theorems']+len(newAuditNames)")
s=s.replace('304 core','440 core').replace('Verified 9 native source hashes','Verified 10 source hashes (six new entry modules, four reused shared modules)')
s=s.replace("s.setdefault('nmrcoupling2023',{})","s.setdefault('nmrcoupling2022',{})")
(w/'register_nmrcoupling2023.py').write_text(s)
