from pathlib import Path
w=Path('work');r=w/'turn1064_recovery';s=(w/'generate_rearrangement1504_experiment.py').read_text().replace('rearrangement1504','pericyclic1943').replace('Rearrangement','Pericyclic').replace('rearrangement_reaction_batch_v1','pericyclic_reaction_batch_v1').replace('REARRANGEMENT_REACTION_SPEC','PERICYCLIC_REACTION_SPEC')
s=s.replace("sft.chemistry.__path__=[str((w/'pinned_pericyclic1943/sft/chemistry').resolve())]+list(sft.chemistry.__path__)","sft.chemistry.__path__=[str((w/'pinned_pericyclic1942/sft/chemistry').resolve())]+list(sft.chemistry.__path__)")
(w/'generate_pericyclic1943_experiment.py').write_text(s);exec(s,{})
s=(r/'SFT/Chemistry/RearrangementValidation.lean').read_text().replace('Rearrangement','Pericyclic').replace('ORG-011','ORG-012').replace('exact-org-011-comparison','exact-org-012-comparison').replace('import SFT.Chemistry.PericyclicSource','import SFT.Chemistry.PericyclicAnalysis').replace('PericyclicSource.authority input','PericyclicSource.authority input.source').replace('PericyclicAnalysis.analysis input','PericyclicAnalysis.exactAnalysis input').replace('field input.analysisDocument "explicit_claisen_source_product_pairs_in_source_order"','field input.source.analysisDocument "primary_table_rows_in_source_order"').replace('sha256:2e200b570d0a407ef960fc02e0cd203d73f970af0c666fe5478f930385ef1a27','sha256:93c98ac499a34a654e87e1e81fa3ae40d06a5ae8e0efc68ff5550951355b22a4')
a=s.index(' return ["complete official');b=s.index(' Text.append "complete result vector " hash]',a)
s=s[:a]+''' return ["complete official 44-member open-access package and all 43 files retained",
 "all 32 primary reaction rows retained in source order",
 "28 reported experimental ratios and four unresolved rows retained",
 "22 first-class preferences, five second-class preferences and one equal row observed",
 "both relative orientation classes reported in all 28 measured rows",
 "complete 12-page article, 203-page supplement and crystallographic file retained",
'''+s[b:]
(r/'SFT/Chemistry/PericyclicValidation.lean').write_text(s)
s=(w/'build_pericyclic1942_analysis.py').read_text().replace("['PericyclicAnalysis']","['PericyclicExperiment','PericyclicValidation']").replace('PericyclicAnalysisAudit','PericyclicValidationAudit').replace('pericyclic1942_analysis','pericyclic1943_validation').replace('1942','1943');(w/'build_pericyclic1943_validation.py').write_text(s)
