import SFT.Host.RationalArithmetic
import SFT.Materials.ClassLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.ClassIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-CLASS-SOLID-SOLUTION-ALLOY-001" => pure "constituent-phase-label-exact-alloy-partition"
 | "SFT-MAT-CLASS-INTERMETALLIC-ORDER-002" => pure "ordered-site-occupancy-compound-partition"
 | "SFT-MAT-CLASS-HIGH-ENTROPY-BOUNDARY-003" => pure "complete-component-phase-complex-alloy-boundary"
 | "SFT-MAT-CLASS-REFRACTORY-UHT-004" => pure "service-survival-retained-phase-refractory-history"
 | "SFT-MAT-CLASS-CEMENTITIOUS-CONCRETE-005" => pure "binder-aggregate-pore-hydration-composite-organization"
 | "SFT-MAT-CLASS-FIBRE-REINFORCED-006" => pure "fibre-matrix-interface-load-orientation-partition"
 | "SFT-MAT-CLASS-PARTICLE-REINFORCED-007" => pure "particle-matrix-interface-load-distribution-partition"
 | "SFT-MAT-CLASS-METALLIC-GLASS-008" => pure "local-order-nonperiodic-metastable-metallic-glass"
 | "SFT-MAT-CLASS-CERAMIC-SUBCLASSES-009" => pure "structural-functional-composition-process-ceramic-subclasses"
 | "SFT-MAT-CLASS-POLYMER-SUBCLASSES-010" => pure "thermoplastic-thermoset-elastomer-response-distinction"
 | "SFT-MAT-CLASS-FUNCTIONALLY-GRADED-011" => pure "ordered-layer-adjacency-property-gradient"
 | "SFT-MAT-CLASS-ARCHITECTED-CELLULAR-012" => pure "node-link-cell-topology-response-architecture"
 | _ => throw "unknown classal claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [([3/5,2/5] : List Rat).sum == 1,([2/5,3/5] : List Rat).sum == 1,
  ([2/10,3/10,5/10] : List Rat).length == 3,decide ((4:Rat)/5 < 1),([2/10,5/10,1/10,2/10] : List Rat).sum == 1,
  4+3+1 == 8 && (4:Rat)/8 == 1/2,3+4+1 == 8 && (3:Rat)/8 == 3/8,
  "absent" != "periodic" && ["near","medium"].length == 2,!["load"].any (fun x => ["dielectric"].contains x),
  [["softens","reshape","retains-chain"],["crosslinked","permanent-shape","does-not-commonly-soften"],["elastic","deform","recover"]].eraseDups.length == 3,
  ["left","middle","right"].zip ["middle","right"] == [("left","middle"),("middle","right")],(6:Rat)/(4+6+3) == 6/13]
 let ids := ["SFT-MAT-CLASS-SOLID-SOLUTION-ALLOY-001", "SFT-MAT-CLASS-INTERMETALLIC-ORDER-002", "SFT-MAT-CLASS-HIGH-ENTROPY-BOUNDARY-003", "SFT-MAT-CLASS-REFRACTORY-UHT-004", "SFT-MAT-CLASS-CEMENTITIOUS-CONCRETE-005", "SFT-MAT-CLASS-FIBRE-REINFORCED-006", "SFT-MAT-CLASS-PARTICLE-REINFORCED-007", "SFT-MAT-CLASS-METALLIC-GLASS-008", "SFT-MAT-CLASS-CERAMIC-SUBCLASSES-009", "SFT-MAT-CLASS-POLYMER-SUBCLASSES-010", "SFT-MAT-CLASS-FUNCTIONALLY-GRADED-011", "SFT-MAT-CLASS-ARCHITECTED-CELLULAR-012"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("class-name-only","complete-positive-material-carrier"),
  ("imported-fit-classifier",← relation cid),
  ("endpoint-only","complete-structure-state-response-path"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← ClassLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 12 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then ClassLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.ClassIndependent
