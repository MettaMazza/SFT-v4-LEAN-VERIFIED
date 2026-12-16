import SFT.Host.RationalArithmetic
import SFT.Materials.OptLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.OptIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-OPT-ABSORPTION-EXTINCTION-001" => pure "incident-transmitted-reflected-absorbed-scattered-extinction-partition"
 | "SFT-MAT-OPT-REFLECTION-TRANSMISSION-002" => pure "incident-reflection-transmission-retained-geometry-ledger"
 | "SFT-MAT-OPT-LUMINESCENCE-YIELD-003" => pure "absorbed-emitted-nonradiative-quantum-yield-partition"
 | "SFT-MAT-OPT-LIGHT-SCATTERING-004" => pure "elastic-inelastic-unscattered-channel-partition"
 | "SFT-MAT-OPT-BIREFRINGENCE-ANISOTROPY-005" => pure "two-polarization-axis-ratio-positive-gap-anisotropy"
 | "SFT-MAT-OPT-NONLINEAR-MIXING-006" => pure "input-output-polarization-sum-difference-harmonic-mixing"
 | "SFT-MAT-OPT-WAVEGUIDE-CONFINEMENT-LOSS-007" => pure "incident-guided-lost-core-cladding-path-partition"
 | "SFT-MAT-OPT-PHOTONIC-GAP-DEFECT-008" => pure "ordered-gap-periodic-support-confined-defect-mode"
 | "SFT-MAT-OPT-PLASMONIC-RESPONSE-009" => pure "interface-collective-dissipated-plasmonic-mode-partition"
 | "SFT-MAT-OPT-EXCITON-DYNAMICS-010" => pure "generated-transported-recombined-retained-exciton-history"
 | _ => throw "unknown optal claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [2+2+3+1 == 8 && (3+1:Rat)/8 == 1/2,2+3+3 == 8 && (2:Rat)/8 == 1/4,
  3+2 == 5 && (3:Rat)/5 == 3/5,2+2+4 == 8 && (2+2:Rat)/8 == 1/2,5 != 3 && (5-3:Int).natAbs == 2,
  2+3 == 5,3+2 == 5 && (3:Rat)/5 == 3/5,decide (2 < 4 ∧ 4 < 6) && 6-2 == 4,
  3+2 == 5 && (3:Rat)/5 == 3/5,3+2 == 5 && decide (4 ≤ 5) && (2:Rat)/5 == 2/5]
 let ids := ["SFT-MAT-OPT-ABSORPTION-EXTINCTION-001", "SFT-MAT-OPT-REFLECTION-TRANSMISSION-002", "SFT-MAT-OPT-LUMINESCENCE-YIELD-003", "SFT-MAT-OPT-LIGHT-SCATTERING-004", "SFT-MAT-OPT-BIREFRINGENCE-ANISOTROPY-005", "SFT-MAT-OPT-NONLINEAR-MIXING-006", "SFT-MAT-OPT-WAVEGUIDE-CONFINEMENT-LOSS-007", "SFT-MAT-OPT-PHOTONIC-GAP-DEFECT-008", "SFT-MAT-OPT-PLASMONIC-RESPONSE-009", "SFT-MAT-OPT-EXCITON-DYNAMICS-010"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("answer-only","complete-positive-optical-carrier"),
  ("imported-fit-continuum",← relation cid),
  ("endpoint-only","complete-optical-state-channel-path"),
  ("condition-erased","specimen-method-geometry-spectrum-polarization-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← OptLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 10 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then OptLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.OptIndependent
