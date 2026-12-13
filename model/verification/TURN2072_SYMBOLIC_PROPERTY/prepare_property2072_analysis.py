from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.loads((w/'property2072_spec.json').read_text())
s=(r/'DatabaseProvenanceAnalysis.lean').read_text().replace('DatabaseProvenanceAnalysis','SymbolicPropertyAnalysis').replace('SFT-CHEM-DATABASE-IDENTITY-PROVENANCE-011',spec['claim_id']).replace('"011"','"012"')
a=s.index('def targetIds');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'def targetIds : List String := '+json.dumps([t['target_id']for t in spec['target_rows']])+'\ndef independentSurface := MolecularGraphAnalysis.independentSurface\n'+s[b:]
s=s.replace('("independent_cross_source_identity_count",.integer (.ofNat count)),','("independent_record_count",.integer (.ofNat count)),\n  ("independent_cross_format_atom_bond_reconstruction_passed",.boolean passed),')
(r/'SymbolicPropertyAnalysis.lean').write_text(s)
