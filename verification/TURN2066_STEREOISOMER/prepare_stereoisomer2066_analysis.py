from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'stereoisomer2066_spec.json'));q=lambda x:json.dumps(x,ensure_ascii=False)
s=(r/'ChemicalSubstructureAnalysis.lean').read_text().replace('ChemicalSubstructureAnalysis','StereoisomerEnumerationAnalysis').replace('field x "003"','field x "005"')
s='import SFT.Chemistry.ConstitutionalIsomerAnalysis\nimport SFT.Chemistry.ResonanceEquivalentValidation\n'+s
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def identifiersPath');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def stereoRecordPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-5288826-full-2d-capture-url.json"
def smilesReading (record : Value) (requestedName : String) : Except String Value := do
 let props ← ConstitutionalIsomerAnalysis.getDefault record "props" (.array []) >>= array
 props.foldlM (fun last prop=>do
  let urn ← ConstitutionalIsomerAnalysis.getDefault prop "urn" (.object [])
  let value ← ConstitutionalIsomerAnalysis.getDefault prop "value" (.object [])
  let label ← ConstitutionalIsomerAnalysis.getDefault urn "label" .null
  let name ← ConstitutionalIsomerAnalysis.getDefault urn "name" .null
  let fallback ← ConstitutionalIsomerAnalysis.getDefault value "fval" .null
  let fallback ← ConstitutionalIsomerAnalysis.getDefault value "ival" fallback
  let held ← ConstitutionalIsomerAnalysis.getDefault value "sval" fallback
  pure (if equal label (.text "SMILES") && equal name (.text requestedName) then held else last)) .null
-- The pinned PubChem descriptor records supply scalar sval strings. Preserve
-- original scalar str conversion, including None, using the existing adapter.
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let record ← match records.find? (fun row=>Text.equal row.path stereoRecordPath) with
  | none=>throw (Text.append "source file absent: " stereoRecordPath)
  | some row=>pure row
 let compounds ← field (XrayDiffractionJSON.view record.document) "PC_Compounds" >>= array
 let record ← ConjugatedSupportAnalysis.valueAt compounds 0
 let absolute ← smilesReading record "Absolute" >>= ResonanceEquivalentValidation.metadataString
 let connectivity ← smilesReading record "Connectivity" >>= ResonanceEquivalentValidation.metadataString
 let count := ((Text.chars absolute).filter fun c=>c=='@').length
 pure (count,!Text.equal absolute connectivity && count≥5)
'''+s[b:]
s=s.replace('"independent_substructure_row_count"','"independent_stereo_marker_count"');(r/'StereoisomerEnumerationAnalysis.lean').write_text(s)
s=(w/'prepare_constitutional2065_bindings.py').read_text().replace('ConstitutionalIsomer','StereoisomerEnumeration').replace('2065','2066').replace("['004']","['005']");(w/'prepare_stereoisomer2066_bindings.py').write_text(s)
s=(w/'build_constitutional2065_bindings.py').read_text().replace('ConstitutionalIsomer','StereoisomerEnumeration').replace('2065','2066');(w/'build_stereoisomer2066_bindings.py').write_text(s)
