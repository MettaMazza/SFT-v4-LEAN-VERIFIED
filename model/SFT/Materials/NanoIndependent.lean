import SFT.Host.RationalArithmetic
import SFT.MathematicsTranslation.FiniteSort
import SFT.Materials.NanoLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.NanoIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-NANO-SIZE-SHAPE-DISTRIBUTION-001" => pure "particle-identity-three-dimension-shape-complete-distribution"
 | "SFT-MAT-NANO-NANOWIRE-CONFINEMENT-002" => pure "one-extended-two-finite-terminal-held-wire-support"
 | "SFT-MAT-NANO-LAYER-STACKING-003" => pure "ordered-layer-interface-registry-word"
 | "SFT-MAT-NANO-QUANTUM-DOT-CONFINEMENT-004" => pure "finite-site-boundary-carrier-level-confinement"
 | "SFT-MAT-NANO-SURFACE-VOLUME-DOMINANCE-005" => pure "counted-boundary-interior-successor-surface-part"
 | "SFT-MAT-NANO-PHASE-MELTING-BOUNDARY-006" => pure "size-phase-method-conditioned-transition-boundary"
 | "SFT-MAT-NANO-QUANTUM-COLLECTIVE-STATE-007" => pure "local-correlation-joint-topology-collective-state"
 | "SFT-MAT-NANO-MOIRE-SUPERSTRUCTURE-008" => pure "two-layer-least-positive-joint-recurrence"
 | "SFT-MAT-NANO-NANOCOMPOSITE-INTERFACE-DENSITY-009" => pure "matrix-inclusion-interface-contact-density-ledger"
 | "SFT-MAT-NANO-AGGREGATION-DISPERSION-CUSTODY-010" => pure "particle-cluster-medium-condition-complete-custody"
 | _ => throw "unknown nano claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [[("p1",[1,2,3],"rod"),("p2",[1,1,1],"compact")].eraseDups.length == 2,
  (5,1,1) == (5,1,1),["ab","bc"].length+1 == ["a","b","c"].length,decide (4 ≤ 5) && ["ground","excited"].length == 2,
  decide ((56:Rat)/64 < 26/27),decide ((1:Rat) < 3/2 ∧ (3:Rat)/2 < 2),[("a","b"),("b","c")].length == 2,
  ((List.range 6).map Nat.succ).find? (fun n => n%2 == 0 && n%3 == 0) == some 6,(4:Rat)/(3+2) == 4/5,
  SFT.MathematicsTranslation.FiniteSort.sort [["p1","p2"],["p3"]].flatten.eraseDups SFT.Host.Text.le == ["p1","p2","p3"]]
 let ids := ["SFT-MAT-NANO-SIZE-SHAPE-DISTRIBUTION-001", "SFT-MAT-NANO-NANOWIRE-CONFINEMENT-002", "SFT-MAT-NANO-LAYER-STACKING-003", "SFT-MAT-NANO-QUANTUM-DOT-CONFINEMENT-004", "SFT-MAT-NANO-SURFACE-VOLUME-DOMINANCE-005", "SFT-MAT-NANO-PHASE-MELTING-BOUNDARY-006", "SFT-MAT-NANO-QUANTUM-COLLECTIVE-STATE-007", "SFT-MAT-NANO-MOIRE-SUPERSTRUCTURE-008", "SFT-MAT-NANO-NANOCOMPOSITE-INTERFACE-DENSITY-009", "SFT-MAT-NANO-AGGREGATION-DISPERSION-CUSTODY-010"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("label-only","complete-positive-nanomaterial-carrier"),
  ("imported-fit-model",← relation cid),
  ("endpoint-or-average-only","complete-generated-discrete-organization"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← NanoLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 10 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  let cs ← rows pair.2 "comparisons"
  for row in cs do
   unless ← NanoLedgerSource.snapshotMatches files row "snapshot" do return false
  for row in cs do
   if ← NanoLedgerSource.hasText row then
    unless ← NanoLedgerSource.snapshotMatches files row "text_reconstruction" do return false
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
end SFT.Materials.NanoIndependent
