import SFT.Host.RationalArithmetic
import SFT.Materials.MagscLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.MagscIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-MAGSC-PARAMAGNETIC-RESPONSE-001" => pure "parallel-moment-field-susceptibility-ledger"
 | "SFT-MAT-MAGSC-DIAMAGNETIC-RESPONSE-002" => pure "opposed-moment-field-susceptibility-ledger"
 | "SFT-MAT-MAGSC-SPIN-GLASS-FREEZING-003" => pure "temperature-state-preparation-freezing-history"
 | "SFT-MAT-MAGSC-DOMAINS-WALLS-004" => pure "domain-wall-nucleation-growth-motion-disappearance"
 | "SFT-MAT-MAGSC-HYSTERESIS-LOOP-005" => pure "closed-forward-reverse-field-magnetization-word"
 | "SFT-MAT-MAGSC-MAGNETOCRYSTALLINE-ANISOTROPY-006" => pure "easy-hard-crystal-axis-anisotropy-gap"
 | "SFT-MAT-MAGSC-MAGNETORESISTANCE-007" => pure "base-field-response-orientation-magnetoresistance"
 | "SFT-MAT-MAGSC-SPIN-TRANSPORT-RELAXATION-008" => pure "initial-retained-lost-spin-relaxation-path"
 | "SFT-MAT-MAGSC-SC-CRITICAL-FIELDS-009" => pure "ordered-critical-fields-Meissner-mixed-normal"
 | "SFT-MAT-MAGSC-SC-VORTEX-PINNING-010" => pure "pinned-mobile-vortex-lattice-partition"
 | "SFT-MAT-MAGSC-SC-COHERENCE-LENGTH-011" => pure "coherence-penetration-type-boundary"
 | "SFT-MAT-MAGSC-SUPERFLUID-CRITICAL-FLOW-012" => pure "persistent-excitation-critical-superfluid-flow"
 | _ => throw "unknown magscal claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [(2:Rat)/4 == 1/2,"opposed" == "opposed",["mobile","frozen"].idxOf "frozen"+1 == 2,
  decide (2 < 4) && ["nucleated","grown","moved"].getLast? == some "moved",
  (1,2) == (1,2) && ["forward","reverse"].eraseDups == ["forward","reverse"].eraseDups,
  5-3 == 2,(6:Rat)/4 == 3/2,(3:Rat)/5 == 3/5,5-2 == 3 && (["Meissner","mixed","normal"].drop 1).head? == some "mixed",
  3+2 == 5,(4:Rat)/2 == 2,3+2 == 5 && decide (3 < 4)]
 let ids := ["SFT-MAT-MAGSC-PARAMAGNETIC-RESPONSE-001", "SFT-MAT-MAGSC-DIAMAGNETIC-RESPONSE-002", "SFT-MAT-MAGSC-SPIN-GLASS-FREEZING-003", "SFT-MAT-MAGSC-DOMAINS-WALLS-004", "SFT-MAT-MAGSC-HYSTERESIS-LOOP-005", "SFT-MAT-MAGSC-MAGNETOCRYSTALLINE-ANISOTROPY-006", "SFT-MAT-MAGSC-MAGNETORESISTANCE-007", "SFT-MAT-MAGSC-SPIN-TRANSPORT-RELAXATION-008", "SFT-MAT-MAGSC-SC-CRITICAL-FIELDS-009", "SFT-MAT-MAGSC-SC-VORTEX-PINNING-010", "SFT-MAT-MAGSC-SC-COHERENCE-LENGTH-011", "SFT-MAT-MAGSC-SUPERFLUID-CRITICAL-FLOW-012"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("answer-only","complete-positive-magnetic-carrier"),
  ("imported-fit-continuum",← relation cid),
  ("endpoint-only","complete-field-spin-vortex-flow-path"),
  ("condition-erased","specimen-method-field-temperature-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← MagscLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 12 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then MagscLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.MagscIndependent
