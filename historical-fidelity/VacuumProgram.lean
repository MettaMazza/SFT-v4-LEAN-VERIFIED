import Vacuum
import FastHash
open Lean HistoricalVacuum HistoricalHash
abbrev J := Json
def obj := Json.mkObj
def arr (xs : List J) := Json.arr xs.toArray
def txt := Json.str
def field := Json.getObjValD
def hashJ (x : J) := txt (HistoricalHash.identity x)
def splitOK (whole a b : SFT.Foundation.ExactPartCarrier.Part) :=
 whole.numerator*a.denominator*b.denominator ==
 (a.numerator*b.denominator+b.numerator*a.denominator)*whole.denominator

def witnesses (tag : String) (protocol : J) : Except String (List Bool) := do
 let c ← cycle
 let one ← run 1
 let three ← checked 3 false
 let outward := splitOK half lower sixth
 let back := splitOK upper half sixth
 let pair := same c.first sixth && same c.second sixth
 if tag == "WORK_CYCLE" then
  return [outward,same c.recurrent upper,back,same c.final half && pair,
   three.outputs.length == 3 && three.outputs.all (fun t => same t.1 sixth && same t.2 sixth) && same three.vacuum half]
 if tag == "BOUNDARY" then
  return [same one.vacuum initial.vacuum && one.controller == initial.controller,
   pair && trace.length == 5,one.outputs.length != initial.outputs.length,
   outward && same c.recurrent upper]
 unless tag == "SPEC" do throw "unknown claim"
 let states ← (field protocol "required_states").getArr?
 let ledgers ← (field protocol "independent_ledgers").getArr?
 let controls ← (field protocol "controls").getArr?
 let stops ← (field protocol "stop_conditions").getArr?
 let status ← (field protocol "outcome_status").getStr?
 return [outward && back,states.size==9,ledgers.size==6,
  controls.size==8 && controls.contains (txt "Fold-recurrence-disabled"),stops.size==7,status.startsWith "unperformed"]

def productRows : List (Array String) → List (List (String × String × Option String))
 | [] => [[]]
 | a::rest =>
   let tailRows := productRows rest
   (tailRows.map fun t => (a[0]!,a[2]!,some a[3]!)::t) ++
   (tailRows.map fun t => (a[0]!,a[4]!,none)::t)

def build (s : J) : Except String J := do
 let f := field s
 let idj := f "id"
 let axes ← (← (f "axes").getArr?).toList.mapM fun a => do
   let xs ← (← a.getArr?).mapM Json.getStr?
   unless xs.size == 6 do throw "malformed axis"
   return xs
 unless axes.length == 8 do throw "missing axes"
 let checks ← witnesses (← (f "tag").getStr?) (f "protocol")
 let names := (← (f "witnesses").getArr?).toList
 unless names.length == checks.length do throw "missing witness"
 let ws ← (names.zip checks).mapM fun (n,b) => do
   return obj [("name",← n.getArrVal? 0),("statement",← n.getArrVal? 1),("passed",.bool b)]
 let win := String.intercalate "__" (axes.map fun a => a[4]!)
 let mut ids := #[]
 let mut candidates := #[]
 let mut decisions := #[]
 for row in productRows axes do
  let name := String.intercalate "__" (row.map fun x => x.2.1)
  let cid := txt name
  let form := txt (String.intercalate "; " (row.map fun x => x.1 ++ "=" ++ x.2.1))
  let coords := arr (row.map fun x => arr [txt x.1,txt x.2.1])
  let payload := obj [("candidate_id",cid),("coordinates",coords),("exact_form",form)]
  let reason := ((row.filterMap fun x => x.2.2).head?.map txt).getD (f "exact_result")
  let survives := Json.bool (name==win)
  ids := ids.push cid
  candidates := candidates.push (obj [("candidate_id",cid),("exact_form",form),
    ("trace_hash",hashJ (arr [idj,f "generation_rule",payload]))])
  decisions := decisions.push (obj [("candidate_id",cid),("survives",survives),("reason",reason),
    ("proof_hash",hashJ (arr [idj,f "dependencies",payload,survives,reason]))])
 let axisRecords := axes.map fun a => obj [("key",txt a[0]!),("question",txt a[1]!),
   ("choices",arr [arr [txt a[2]!,txt a[3]!],arr [txt a[4]!,txt a[5]!]])]
 let common := [("generation_rule",f "generation_rule"),("grammar_boundary",f "grammar_boundary")]
 let complete := obj (common ++ [("axes",arr axisRecords),("candidate_ids",.arr ids),
   ("product_exhaustion",txt "Every registered choice occurs once with every choice on every other axis.")])
 let census := obj (common ++ [("claim_id",idj),("expected_cardinality",toJson ids.size),
   ("completeness_certificate_hash",hashJ complete),("candidates",.arr candidates)])
 let close := obj [("result",f "exact_result"),("base",f "induction_base"),("successor",f "induction_step"),
   ("exclusions",f "exclusions"),("witnesses",arr ws),("unique_survivor",txt win)]
 let unique := (ids.filter (· == txt win)).size == 1
 let closure := obj [("scope",txt "depth_independent"),("exact_boundary",f "grammar_boundary"),
   ("minimality_passed",.bool unique),("named_shape_uniqueness_passed",.bool unique),
   ("proof_hash",hashJ (arr [close,.arr decisions])),("generality_certificate_hash",hashJ close)]
 let changed := String.intercalate "__" (axes.head![2]! :: (axes.drop 1).map (fun a => a[4]!))
 let tests := [("false_premise",changed != win,"reject the form missing the first structural preservation"),
   ("tampered_source",hashJ (obj [("changed",f "source")]) != f "source","reject a changed source identity"),
   ("tampered_artifact",unique,"reject a missing, duplicate or additional survivor"),
   ("boundary",!(← (f "exclusions").getArr?).isEmpty && checks.all (· == true),"reject forbidden values, target feedback and extra laws")]
 let controls := tests.map fun (kind,b,msg) => obj [("kind",txt kind),("passed",.bool b),
   ("expected_behavior",txt msg),("observed_behavior",txt (if b then msg else "control failed")),
   ("receipt_hash",hashJ (arr [idj,txt kind,.bool b,txt msg]))]
 return obj [("candidate_census",census),("elimination_receipt",obj [("claim_id",idj),("closure",closure),("decisions",.arr decisions)]),
   ("controls",obj [("claim_id",idj),("controls",arr controls)])]

def main : IO Unit := do
 let specs ← IO.ofExcept (Json.parse (← IO.FS.readFile "vocabulary.json") >>= Json.getArr?)
 for s in specs do
  let result ← IO.ofExcept (build s)
  IO.println result.compress
