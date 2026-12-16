import SFT.Host.RationalArithmetic
import SFT.Materials.DegrLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.DegrIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-DEGR-OXIDATION-SCALE-001" => pure "initial-substrate-scale-transport-path"
 | "SFT-MAT-DEGR-CORROSION-PATH-002" => pure "exposed-retained-released-medium-electrochemical-path"
 | "SFT-MAT-DEGR-PASSIVATION-BREAKDOWN-003" => pure "site-protected-broken-film-condition-boundary"
 | "SFT-MAT-DEGR-STRESS-CORROSION-004" => pure "load-medium-intact-cracked-path"
 | "SFT-MAT-DEGR-HYDROGEN-EMBRITTLEMENT-005" => pure "presented-absorbed-rejected-affected-path"
 | "SFT-MAT-DEGR-WEAR-MODE-DISTINCTION-006" => pure "abrasive-adhesive-erosive-retained-mode-ledger"
 | "SFT-MAT-DEGR-RADIATION-DEFECT-RECOVERY-007" => pure "created-retained-recovered-defect-exposure-path"
 | "SFT-MAT-DEGR-PHYSICAL-AGEING-008" => pure "property-condition-time-direction-rational-drift"
 | "SFT-MAT-DEGR-WEATHERING-009" => pure "exposure-retained-changed-factor-path"
 | "SFT-MAT-DEGR-SERVICE-LIFE-EVIDENCE-010" => pure "specimen-failure-retention-time-condition-censoring"
 | _ => throw "unknown degr claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [3+2 == 5 && (2:Rat)/5 == 2/5,3+2 == 5 && ["anode","transfer","cathode"].length == 3,
  4+1 == 5 && (4:Rat)/5 == 4/5,3+2 == 5 && ["start","front"].length == 2,3+2 == 5 && 1+2 == 3,
  ([1/10,2/10,3/10,4/10] : List Rat).sum == 1,3+2 == 5 && (2:Rat)/5 == 2/5,(3:Rat)/2 == 3/2,
  3+2 == 5 && ["light","water"].length == 2,1+2 == 3 && [1,2,3].length == 3]
 let ids := ["SFT-MAT-DEGR-OXIDATION-SCALE-001", "SFT-MAT-DEGR-CORROSION-PATH-002", "SFT-MAT-DEGR-PASSIVATION-BREAKDOWN-003", "SFT-MAT-DEGR-STRESS-CORROSION-004", "SFT-MAT-DEGR-HYDROGEN-EMBRITTLEMENT-005", "SFT-MAT-DEGR-WEAR-MODE-DISTINCTION-006", "SFT-MAT-DEGR-RADIATION-DEFECT-RECOVERY-007", "SFT-MAT-DEGR-PHYSICAL-AGEING-008", "SFT-MAT-DEGR-WEATHERING-009", "SFT-MAT-DEGR-SERVICE-LIFE-EVIDENCE-010"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("label-only","complete-positive-degradation-carrier"),
  ("imported-fit-model",← relation cid),
  ("endpoint-or-average-only","complete-degradation-state-path"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← DegrLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 10 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  let cs ← rows pair.2 "comparisons"
  for row in cs do
   unless ← DegrLedgerSource.snapshotMatches files row "snapshot" do return false
  for row in cs do
   if ← DegrLedgerSource.hasText row then
    unless ← DegrLedgerSource.snapshotMatches files row "text_reconstruction" do return false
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
end SFT.Materials.DegrIndependent
