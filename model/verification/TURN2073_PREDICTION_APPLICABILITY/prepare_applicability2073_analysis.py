from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.loads((w/'applicability2073_spec.json').read_text())
s=(r/'DatabaseProvenanceAnalysis.lean').read_text().replace('DatabaseProvenanceAnalysis','PredictionApplicabilityAnalysis').replace('SFT-CHEM-DATABASE-IDENTITY-PROVENANCE-011',spec['claim_id']).replace('"011"','"013"')
a=s.index('def targetIds');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'def targetIds : List String := '+json.dumps([t['target_id']for t in spec['target_rows']])+'''
def propertyPath (path : String) : Bool :=
 let startPath:="experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-cid-"
 let suffix:="-full-2d-property-url.json"
 Text.isPrefix startPath.toUTF8.data.toList path.toUTF8.data.toList &&
 Text.isPrefix suffix.toUTF8.data.toList.reverse path.toUTF8.data.toList.reverse &&
 !Text.contains (String.ofList ((Text.chars path).drop (Text.chars startPath).length)) "/"
def independentSurface (analysis : Value) (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Bool) := do
 let failures ← (records.filter (fun row=>propertyPath row.path)).filterM fun row=>do
  let record:=XrayDiffractionJSON.view row.document
  let fault ← ConstitutionalIsomerAnalysis.getDefault record "Fault" (.object [])
  let message ← ConstitutionalIsomerAnalysis.getDefault fault "Message" .null
  pure (equal message (.text "Invalid property"))
 let recorded ← field analysis "source_surface" >>= fun x=>field x "transport_failure_count"
 pure (failures.length,failures.length==12 && equal recorded (.integer 12))
''' +s[b:]
s=s.replace('← independentSurface records texts','← independentSurface analysis records texts').replace('independent_cross_source_identity_count','independent_invalid_route_count')
(r/'PredictionApplicabilityAnalysis.lean').write_text(s)
