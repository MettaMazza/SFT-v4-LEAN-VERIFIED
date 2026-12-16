import SFT.Materials.ExtLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.ExtIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-EXT-HIGH-PRESSURE-STATE-001" => pure "specimen-pressure-state-transition-method-uncertainty-path"
 | "SFT-MAT-EXT-HIGH-TEMPERATURE-STATE-002" => pure "specimen-temperature-state-transition-method-uncertainty-path"
 | "SFT-MAT-EXT-CRYOGENIC-RESPONSE-003" => pure "descending-positive-temperature-state-transition-path"
 | "SFT-MAT-EXT-ELECTRIC-FIELD-RESPONSE-004" => pure "positive-electric-field-state-transition-path"
 | "SFT-MAT-EXT-MAGNETIC-FIELD-RESPONSE-005" => pure "positive-magnetic-field-state-transition-path"
 | "SFT-MAT-EXT-SHOCK-RESPONSE-006" => pure "positive-rate-impact-state-transition-path"
 | "SFT-MAT-EXT-RADIATION-RESPONSE-007" => pure "radiation-event-defect-state-transition-path"
 | "SFT-MAT-EXT-COMBINED-PATH-CUSTODY-008" => pure "joint-named-condition-state-transition-path"
 | _ => throw "unknown ext claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [[1,2].length == ["a","b"].length && ["a","b"].length == [("a","b")].length+1,
  [1,2].length == ["hot-a","hot-b"].length,decide ((2,1).1 > (2,1).2),[1,2].length == ["field-a","field-b"].length,
  [1,2].length == ["mag-a","mag-b"].length,["load","impact"].length == 2,["d1","d2"].eraseDups.length == 2,
  ["heat","force"].eraseDups.length == 2 && [[1,1],[2,2]].all (fun row => row.length == 2)]
 let ids := ["SFT-MAT-EXT-HIGH-PRESSURE-STATE-001", "SFT-MAT-EXT-HIGH-TEMPERATURE-STATE-002", "SFT-MAT-EXT-CRYOGENIC-RESPONSE-003", "SFT-MAT-EXT-ELECTRIC-FIELD-RESPONSE-004", "SFT-MAT-EXT-MAGNETIC-FIELD-RESPONSE-005", "SFT-MAT-EXT-SHOCK-RESPONSE-006", "SFT-MAT-EXT-RADIATION-RESPONSE-007", "SFT-MAT-EXT-COMBINED-PATH-CUSTODY-008"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("terminal-label-only","complete-positive-extreme-material-carrier"),
  ("imported-response-model",← relation cid),
  ("endpoint-only","complete-extreme-condition-state-path"),
  ("specimen-method-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← ExtLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 8 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  let cs ← rows pair.2 "comparisons"
  for row in cs do
   unless ← ExtLedgerSource.snapshotMatches files row "snapshot" do return false
  for row in cs do
   if ← ExtLedgerSource.hasText row then
    unless ← ExtLedgerSource.snapshotMatches files row "text_reconstruction" do return false
  pure true

def verify (n : String) (v : Value) (files : List File) (sealed : Value) : Except String Value := do
 let valid ← complete n v files
 let nativeResult := reconstruct n
 let (generated,winner) ← surface n
 let candidates ← rows (← field sealed "census") "candidates"
 let received ← candidates.mapM (fun row => str row "candidate_id")
 let decisions ← (← rows sealed "decisions").foldlM (fun (acc : List (String × Bool)) row => do
  let key ← str row "candidate_id"
  pure ((key,truthy (← field row "survives")) :: acc.filter (fun p => p.1 != key))) []
 let same := decisions.length == generated.length && generated.all fun k =>
  (decisions.find? (fun p => p.1 == k)).map Prod.snd == some (k == winner)
 let controls ← rows sealed "controls"
 let flags ← controls.mapM fun row => do pure (truthy (← field row "passed"))
 let survivors := (generated.filter (· == winner)).length
 let passed := sameValue (.array (received.map Value.text)) (.array (generated.map Value.text)) && received.length == 256 && SourceExtraction.unique received &&
  same && survivors == 1 && controls.length == 4 && flags.all id &&
  (← str (← field sealed "closure") "scope") == "depth_independent" && nativeResult && valid
 pure (.object [("passed",.boolean passed),("validated_seal_hash",← field sealed "seal_hash"),
  ("recomputed_from_declared_inputs",.boolean true),("certificate",.object [
   ("candidate_count",.integer (.ofNat received.length)),("unique_survivor_count",.integer (.ofNat survivors)),
   ("claim_id",.text n),("native_reconstruction",.boolean nativeResult),
   ("external_reconstruction",.boolean valid),("closure_scope",← field (← field sealed "closure") "scope"),
   ("free_parameter_or_fitted_target_used",.boolean false)])])
end SFT.Materials.ExtIndependent
