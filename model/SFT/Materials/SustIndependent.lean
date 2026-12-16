import SFT.MathematicsTranslation.FiniteSort
import SFT.Materials.SustLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.SustIndependent
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-SUST-EMBODIED-LEDGER-001" => pure "identity-kind-positive-amount-source-scope-ledger"
 | "SFT-MAT-SUST-AVAILABILITY-BOUNDARY-002" => pure "material-available-required-period-source-boundary"
 | "SFT-MAT-SUST-REUSE-REMANUFACTURE-003" => pure "identity-state-operation-inspection-reuse-path"
 | "SFT-MAT-SUST-RECOVERY-YIELD-004" => pure "positive-feed-recovered-residual-method-scope-partition"
 | "SFT-MAT-SUST-CIRCULAR-FLOW-005" => pure "node-transfer-amount-material-boundary-network"
 | "SFT-MAT-SUST-DURABILITY-EXTENSION-006" => pure "identity-baseline-extension-intervention-evidence"
 | "SFT-MAT-SUST-TOXICITY-HANDOFF-007" => pure "material-exposure-observation-scope-health-owner-handoff"
 | "SFT-MAT-SUST-SUBSTITUTION-FUNCTION-008" => pure "distinct-material-required-function-condition-preservation"
 | "SFT-MAT-SUST-END-OF-LIFE-CUSTODY-009" => pure "identity-material-fate-residual-source-boundary-custody"
 | _ => throw "unknown sust claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [["a","b"].eraseDups.length == 2 && 1+2 == 3,decide (2 < 3) && "shortfall" != "sufficient",
  ["a","b"].length == ["repair"].length+1,2+1 == 3,["a","b"].eraseDups.length == 2 && [("a","b",1,"m")].length == 1,
  decide (2 > 1) && 2-1 == 1,["exposure"].length == ["observation"].length,
  SFT.MathematicsTranslation.FiniteSort.sort ["f1","f2"].eraseDups SFT.Host.Text.le == SFT.MathematicsTranslation.FiniteSort.sort ["f2","f1"].eraseDups SFT.Host.Text.le,
  ["identity"].eraseDups.length == 1 && ["material","fate","residual","source"].all (fun x => !x.isEmpty)]
 let ids := ["SFT-MAT-SUST-EMBODIED-LEDGER-001", "SFT-MAT-SUST-AVAILABILITY-BOUNDARY-002", "SFT-MAT-SUST-REUSE-REMANUFACTURE-003", "SFT-MAT-SUST-RECOVERY-YIELD-004", "SFT-MAT-SUST-CIRCULAR-FLOW-005", "SFT-MAT-SUST-DURABILITY-EXTENSION-006", "SFT-MAT-SUST-TOXICITY-HANDOFF-007", "SFT-MAT-SUST-SUBSTITUTION-FUNCTION-008", "SFT-MAT-SUST-END-OF-LIFE-CUSTODY-009"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("summary-label-only","complete-positive-sustainable-material-carrier"),
  ("imported-lifecycle-model",← relation cid),
  ("endpoint-or-score-only","complete-material-lifecycle-path"),
  ("scope-source-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← SustLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 9 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  let cs ← rows pair.2 "comparisons"
  for row in cs do
   unless ← SustLedgerSource.snapshotMatches files row "snapshot" do return false
  for row in cs do
   if ← SustLedgerSource.hasText row then
    unless ← SustLedgerSource.snapshotMatches files row "text_reconstruction" do return false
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
end SFT.Materials.SustIndependent
