from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'substructure2064_spec.json'));q=lambda x:json.dumps(x,ensure_ascii=False)
s=(r/'MolecularGraphIsomorphismAnalysis.lean').read_text().replace('MolecularGraphIsomorphismAnalysis','ChemicalSubstructureAnalysis').replace('field x "002"','field x "003"')
s=s.replace('hiding targetIds claimId resolvedAnalysis exactAnalysis','hiding targetIds claimId resolvedAnalysis exactAnalysis independentSurface')
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def resolvedAnalysis');s=s[:a]+'''def identifiersPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-aspirin-substructure-capture-url.json"
def distinctIdentifiers : List Value → List Value
 | [] => []
 | x::xs => if xs.any (equal x) then distinctIdentifiers xs else x::distinctIdentifiers xs
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let record ← match records.find? (fun row=>Text.equal row.path identifiersPath) with
  | none=>throw (Text.append "source file absent: " identifiersPath)
  | some row=>pure row
 let ids ← field (XrayDiffractionJSON.view record.document) "IdentifierList" >>= fun x=>field x "CID" >>= array
 pure (ids.length,ids.length==100 && (distinctIdentifiers ids).length==100 && ids.any (equal (.integer 2244)))
'''+s[a:]
s=s.replace('("independent_record_count",','("independent_substructure_row_count",').replace('  ("independent_cross_format_atom_bond_reconstruction_passed",.boolean passed),\n','')
(r/'ChemicalSubstructureAnalysis.lean').write_text(s)
# Literal original programme/registration and custody operations, adapted only by source003 bindings.
s=(w/'prepare_isomorphism2062_entry.py').read_text().replace('MolecularGraphIsomorphism','ChemicalSubstructure').replace('2062','2064').replace("['002']","['003']")
(w/'prepare_substructure2064_entry.py').write_text(s)
b=(w/'build_substructure2064.py').read_text().replace("['ChemicalSubstructure']","['ChemicalSubstructureAnalysis','ChemicalSubstructureExperiment','ChemicalSubstructureValidation']")
(w/'build_substructure2064_bindings.py').write_text(b)
