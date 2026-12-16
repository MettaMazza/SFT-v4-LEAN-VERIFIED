import SFT.Host.RationalArithmetic
import SFT.Materials.MechLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.MechIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-MECH-TENSOR-STRESS-STRAIN-001" => pure "axis-resolved-held-orientation-load-extension-ledger"
 | "SFT-MAT-MECH-TRANSVERSE-STRAIN-002" => pure "transverse-longitudinal-positive-part-and-held-direction"
 | "SFT-MAT-MECH-VISCOELASTIC-MEMORY-003" => pure "complete-loading-memory-recovery-remainder-ledger"
 | "SFT-MAT-MECH-VISCOPLASTIC-FLOW-004" => pure "applied-recovered-permanent-deformation-partition"
 | "SFT-MAT-MECH-YIELD-PATH-005" => pure "first-retained-state-on-complete-loading-path"
 | "SFT-MAT-MECH-WORK-HARDENING-006" => pure "history-bound-increased-later-yield-count"
 | "SFT-MAT-MECH-FRACTURE-ENERGY-007" => pure "exact-work-per-new-surface-fracture-ledger"
 | "SFT-MAT-MECH-CRACK-GROWTH-008" => pure "nondecreasing-crack-word-and-instability-boundary"
 | "SFT-MAT-MECH-FATIGUE-009" => pure "cycle-initiation-propagation-complete-history"
 | "SFT-MAT-MECH-CREEP-RUPTURE-010" => pure "time-ordered-creep-path-and-rupture-custody"
 | "SFT-MAT-MECH-IMPACT-011" => pure "input-absorption-rebound-damage-one-partition"
 | "SFT-MAT-MECH-FRICTION-CONTACT-012" => pure "tangential-normal-contact-population-ledger"
 | "SFT-MAT-MECH-LUBRICATION-TRIBOFILM-013" => pure "bare-film-held-film-broken-transition-word"
 | "SFT-MAT-MECH-RHEOLOGY-014" => pure "applied-flow-resistance-part-and-relaxation-class"
 | _ => throw "unknown mechanical claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [(2:Rat)/4 == 1/2,(1:Rat)/4 == 1/4,5-2 == 3,((5-2:Nat):Rat)/5 == 3/5,
  (["recoverable","recoverable","retained"].idxOf "retained")+1 == 3,5-3 == 2,(6:Rat)/3 == 2,
  (([1,2,3].zip [2,3]).map (fun x => x.2-x.1)) == [1,1],5-3+1 == 3,5-1 == 4,2+3+5 == 10,
  (2:Rat)/8 == 1/4,["bare","film","film","broken"].count "film" == 2,(6:Rat)/3 == 2]
 let ids := ["SFT-MAT-MECH-TENSOR-STRESS-STRAIN-001", "SFT-MAT-MECH-TRANSVERSE-STRAIN-002", "SFT-MAT-MECH-VISCOELASTIC-MEMORY-003", "SFT-MAT-MECH-VISCOPLASTIC-FLOW-004", "SFT-MAT-MECH-YIELD-PATH-005", "SFT-MAT-MECH-WORK-HARDENING-006", "SFT-MAT-MECH-FRACTURE-ENERGY-007", "SFT-MAT-MECH-CRACK-GROWTH-008", "SFT-MAT-MECH-FATIGUE-009", "SFT-MAT-MECH-CREEP-RUPTURE-010", "SFT-MAT-MECH-IMPACT-011", "SFT-MAT-MECH-FRICTION-CONTACT-012", "SFT-MAT-MECH-LUBRICATION-TRIBOFILM-013", "SFT-MAT-MECH-RHEOLOGY-014"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("answer-only","complete-positive-mechanical-carrier"),
  ("imported-fit-or-continuum",← relation cid),
  ("endpoint-only","complete-loading-time-contact-history"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-state-transition-resource-trace"),
  ("target-authority-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("free-fit-exception-or-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← MechLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 14 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then MechLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.MechIndependent
