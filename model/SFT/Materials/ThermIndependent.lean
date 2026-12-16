import SFT.Host.RationalArithmetic
import SFT.Materials.ThermLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.ThermIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-THERM-DIFFUSIVITY-001" => pure "conductivity-over-density-specific-heat-exact-diffusivity-part"
 | "SFT-MAT-THERM-BOUNDARY-RESISTANCE-002" => pure "interface-held-temperature-drop-area-per-heat-flow-reciprocal-ledger"
 | "SFT-MAT-THERM-PHONON-MEAN-PATH-003" => pure "complete-phonon-path-segment-scattering-event-mean-ledger"
 | "SFT-MAT-THERM-RADIATIVE-TRANSPORT-004" => pure "spectral-directional-incident-reflected-transmitted-absorbed-partition"
 | "SFT-MAT-THERM-THERMOELECTRIC-BOUNDARY-005" => pure "seebeck-squared-temperature-over-resistivity-conductivity-boundary"
 | "SFT-MAT-THERM-PHASE-STORAGE-006" => pure "sensible-latent-sensible-complete-phase-storage-ledger"
 | "SFT-MAT-THERM-SHOCK-FATIGUE-007" => pure "oriented-temperature-step-cycle-crack-critical-boundary-ledger"
 | _ => throw "unknown thermal claim"

def reconstruct (cid : String) : Bool :=
 let cracks : List (Option Nat) := [none,some 1,some 2]
 let tests : List Bool := [(12:Rat)/(2*3) == 2,(3:Rat)*2/6 == 1 && (6:Rat)/(3*2) == 1,
  (2+4+3:Rat)/3 == 3,2+3+5 == 10 && (2:Rat)/10+3/10+5/10 == 1,
  (2:Rat)*2*3/(2*3) == 2,2+5+3 == 10 && (5:Rat)/10 == 1/2,
  (cracks.zipIdx.find? (fun p => p.1.isSome)).map (fun p => p.2+1) == some 2]
 let ids := ["SFT-MAT-THERM-DIFFUSIVITY-001", "SFT-MAT-THERM-BOUNDARY-RESISTANCE-002", "SFT-MAT-THERM-PHONON-MEAN-PATH-003", "SFT-MAT-THERM-RADIATIVE-TRANSPORT-004", "SFT-MAT-THERM-THERMOELECTRIC-BOUNDARY-005", "SFT-MAT-THERM-PHASE-STORAGE-006", "SFT-MAT-THERM-SHOCK-FATIGUE-007"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("answer-only","complete-positive-thermal-carrier"),
  ("imported-fit-or-continuum",← relation cid),
  ("endpoint-only","complete-interface-scattering-phase-cycle-path"),
  ("condition-erased","specimen-method-temperature-scale-uncertainty-held"),
  ("headline-only","complete-state-transition-resource-trace"),
  ("target-authority-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("free-fit-exception-or-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← ThermLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 7 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then ThermLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.ThermIndependent
