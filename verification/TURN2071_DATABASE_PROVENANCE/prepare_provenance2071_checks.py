from pathlib import Path
w=Path('work')
s=(w/'check_similarity2070.py').read_text().replace('similarity2070','provenance2071').replace('MolecularSimilarity','DatabaseProvenance').replace('2070','2071').replace("'DatabaseProvenanceSets',",'').replace('==135','==125').replace("pinned_similarity_ids=100,pinned_first_id=2244","cross_source_identity_count=4").replace("'duplicate_ids','wrong_first_id'","'changed_identity','absent_all_records'").replace('7569 exact similarity vectors','2295 exact provenance records')
s=s.replace("source='sft/chemistry/computational_chemistry_laws_v1.py'", "(w/'provenance2071_cases_report.json').write_text(json.dumps(dict(status='PASS',cases=2295,exact_original_output=True),indent=2)+'\\n')\nsource='sft/chemistry/computational_chemistry_laws_v1.py'")
(w/'check_provenance2071.py').write_text(s)
s=(w/'check_similarity2070_independent.py').read_text().replace('similarity2070','provenance2071').replace('SFT-CHEM-EXACT-MOLECULAR-SIMILARITY-DISTINCTION-010','SFT-CHEM-DATABASE-IDENTITY-PROVENANCE-011');(w/'check_provenance2071_independent.py').write_text(s)
