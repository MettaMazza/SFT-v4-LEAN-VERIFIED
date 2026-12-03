from pathlib import Path
import json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';spec=json.load(open(w/'constitutional2065_spec.json'));q=lambda x:json.dumps(x,ensure_ascii=False)
s=(r/'ChemicalSubstructureAnalysis.lean').read_text().replace('ChemicalSubstructureAnalysis','ConstitutionalIsomerAnalysis').replace('field x "003"','field x "004"')
s='\n'.join('def claimId : String := '+q(spec['claim_id']) if l.startswith('def claimId') else 'def targetIds : List String := '+q([t['target_id']for t in spec['target_rows']]) if l.startswith('def targetIds') else l for l in s.splitlines())+'\n'
a=s.index('def identifiersPath');b=s.index('def resolvedAnalysis',a)
s=s[:a]+'''def identifiersPath : String := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-formula-census-capture-url.json"
def getDefault (record : Value) (name : String) (fallback : Value) : Except String Value :=
 match record with
 | .object fields=>pure (((fields.find? (fun row=>Text.equal row.1 name)).map Prod.snd).getD fallback)
 | _=>throw "property record requires an object"
def molecularFormula (record : Value) : Except String Value := do
 let props ← getDefault record "props" (.array []) >>= array
 props.foldlM (fun last prop=>do
  let urn ← getDefault prop "urn" (.object [])
  let value ← getDefault prop "value" (.object [])
  let label ← getDefault urn "label" .null
  let name ← getDefault urn "name" .null
  let fallback ← getDefault value "fval" .null
  let fallback ← getDefault value "ival" fallback
  let held ← getDefault value "sval" fallback
  pure (if equal label (.text "Molecular Formula") && equal name .null then held else last)) .null
 def linkedPath (path : String) : Bool :=
 let prefix := "experiments/external_sources/chemistry/snapshots/comp-001-014-whole-subfield-v1/pubchem-c3h8o-linked-cid-"
 let suffix := "-json.json"
 Text.isPrefix prefix.toUTF8.data.toList path.toUTF8.data.toList &&
 Text.isPrefix suffix.toUTF8.data.toList.reverse path.toUTF8.data.toList.reverse &&
 !Text.contains (String.ofList ((Text.chars path).drop (Text.chars prefix).length)) "/"
def independentSurface (records : List RecordInput) (_texts : List TextInput) : Except String (Nat × Nat × Bool) := do
 let record ← match records.find? (fun row=>Text.equal row.path identifiersPath) with
  | none=>throw (Text.append "source file absent: " identifiersPath)
  | some row=>pure row
 let ids ← field (XrayDiffractionJSON.view record.document) "IdentifierList" >>= fun x=>field x "CID" >>= array
 let linked := records.filter (fun row=>linkedPath row.path)
 let formulas ← linked.mapM fun row=>do
  let compounds ← field (XrayDiffractionJSON.view row.document) "PC_Compounds" >>= array
  let record ← ConjugatedSupportAnalysis.valueAt compounds 0
  molecularFormula record
 pure (ids.length,linked.length,
  equal (.array (ids.take 3)) (.array [.integer 3776,.integer 1031,.integer 10903]) &&
  linked.length==3 && equal (.array formulas) (.array [.text "C3H8O",.text "C3H8O",.text "C3H8O"]))
'''+s[b:]
s=s.replace('let (count,passed) ← independentSurface','let (count,linkedCount,passed) ← independentSurface').replace('("independent_substructure_row_count",.integer (.ofNat count)),','("independent_formula_result_count",.integer (.ofNat count)),\n  ("independent_linked_record_count",.integer (.ofNat linkedCount)),')
(r/'ConstitutionalIsomerAnalysis.lean').write_text(s)
s=(w/'prepare_substructure2064_entry.py').read_text().replace('ChemicalSubstructure','ConstitutionalIsomer').replace('2064','2065').replace("['003']","['004']");(w/'prepare_constitutional2065_bindings.py').write_text(s)
b=(w/'build_substructure2064_bindings.py').read_text().replace('ChemicalSubstructure','ConstitutionalIsomer').replace('2064','2065');(w/'build_constitutional2065_bindings.py').write_text(b)
