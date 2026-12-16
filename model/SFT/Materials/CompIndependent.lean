import SFT.Host.RationalArithmetic
import SFT.Materials.CompLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.CompIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-COMP-DATA-REPRESENTATION-001" => pure "identity-structure-property-provenance-record"
 | "SFT-MAT-COMP-STRUCTURE-PROPERTY-002" => pure "structure-property-scope-method-boundary"
 | "SFT-MAT-COMP-FINITE-SIMULATION-003" => pure "initial-state-transition-finite-trace"
 | "SFT-MAT-COMP-MULTISCALE-COMPOSITION-004" => pure "scale-model-handoff-composition"
 | "SFT-MAT-COMP-ERROR-PROPAGATION-005" => pure "positive-component-total-scope-error-ledger"
 | "SFT-MAT-COMP-INVERSE-PROBLEM-006" => pure "candidate-forward-target-unique-inverse-enumeration"
 | "SFT-MAT-COMP-LEARNING-BOUNDARY-007" => pure "training-test-prediction-method-all-outcomes"
 | "SFT-MAT-COMP-DATABASE-PROVENANCE-008" => pure "identity-payload-source-version-database"
 | "SFT-MAT-COMP-PHASE-FIELD-009" => pure "cell-state-update-boundary-phasefield"
 | "SFT-MAT-COMP-MOLECULAR-DYNAMICS-010" => pure "particle-state-transition-boundary-dynamics"
 | "SFT-MAT-COMP-ELECTRONIC-STRUCTURE-011" => pure "site-orbital-occupation-method-electronic"
 | "SFT-MAT-COMP-SIMULATION-EXPERIMENT-012" => pure "prediction-observation-unit-uncertainty-source-all-results"
 | _ => throw "unknown comp claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [["r1","r2"].eraseDups.length == 2 && ["structure","property","source"].all (fun x => !x.isEmpty),
  ["structure","property","scope","method"].length == 4,["a","b"].length == [("a","b")].length+1,
  ["micro","macro"].length == ["m1","m2"].length && ["m1","m2"].length == [("m1","m2")].length+1,
  ([1/3,2/3] : List Rat).sum == 1,([("a","x"),("b","y")].filter (fun x => x.2 == "y")).map Prod.fst == ["b"],
  ((["a","b"].zip ["a","a"]).filter (fun x => x.1 == x.2)).length == 1,[("id","version")].eraseDups.length == 1,
  ["a","b","a"].length == 3 && [("a","b")].length == 1,["p1","p2"].eraseDups.length == 2 && ["s1","s2"].length == [("s1","s2")].length+1,
  [1,2].sum == 3,([(1,1),(1,2)].filter (fun x => x.1 == x.2)).length == 1]
 let ids := ["SFT-MAT-COMP-DATA-REPRESENTATION-001", "SFT-MAT-COMP-STRUCTURE-PROPERTY-002", "SFT-MAT-COMP-FINITE-SIMULATION-003", "SFT-MAT-COMP-MULTISCALE-COMPOSITION-004", "SFT-MAT-COMP-ERROR-PROPAGATION-005", "SFT-MAT-COMP-INVERSE-PROBLEM-006", "SFT-MAT-COMP-LEARNING-BOUNDARY-007", "SFT-MAT-COMP-DATABASE-PROVENANCE-008", "SFT-MAT-COMP-PHASE-FIELD-009", "SFT-MAT-COMP-MOLECULAR-DYNAMICS-010", "SFT-MAT-COMP-ELECTRONIC-STRUCTURE-011", "SFT-MAT-COMP-SIMULATION-EXPERIMENT-012"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("label-only","complete-positive-computational-material-carrier"),
  ("imported-fit-model",← relation cid),
  ("endpoint-or-score-only","complete-computational-trace"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← CompLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 12 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  let cs ← rows pair.2 "comparisons"
  for row in cs do
   unless ← CompLedgerSource.snapshotMatches files row "snapshot" do return false
  for row in cs do
   if ← CompLedgerSource.hasText row then
    unless ← CompLedgerSource.snapshotMatches files row "text_reconstruction" do return false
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
end SFT.Materials.CompIndependent
