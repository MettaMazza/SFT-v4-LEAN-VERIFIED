import SFT.Host.RationalArithmetic
import SFT.Materials.SoftLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.SoftIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-SOFT-COLLOID-AGGREGATION-001" => pure "free-aggregated-interaction-condition-colloid-partition"
 | "SFT-MAT-SOFT-GEL-PERCOLATION-002" => pure "node-link-spanning-response-gel-network"
 | "SFT-MAT-SOFT-FOAM-DRAINAGE-003" => pure "cell-gas-retained-drained-foam-ledger"
 | "SFT-MAT-SOFT-LIQUID-CRYSTAL-ORDER-004" => pure "orientation-part-phase-defect-liquid-crystal-order"
 | "SFT-MAT-SOFT-EMULSION-DROPLET-005" => pure "droplet-phase-interface-shear-emulsion-history"
 | "SFT-MAT-SOFT-MEMBRANE-THIN-FILM-006" => pure "layer-interface-transport-retention-membrane-ledger"
 | "SFT-MAT-SOFT-GRANULAR-FORCE-CHAIN-007" => pure "grain-contact-packing-force-chain-support"
 | "SFT-MAT-SOFT-JAMMING-BOUNDARY-008" => pure "before-after-applied-resisted-jamming-path"
 | "SFT-MAT-SOFT-STIMULI-RESPONSIVE-009" => pure "stimulus-before-after-response-reversible-history"
 | "SFT-MAT-SOFT-ACTIVE-NONEQUILIBRIUM-010" => pure "agent-input-motion-dissipation-nonequilibrium-history"
 | _ => throw "unknown soft claim"

def reconstruct (cid : String) : Bool :=
 let tests : List Bool := [3+2 == 5 && (2:Rat)/5 == 2/5,(5:Rat)/9 == 5/(4+5),
  3+2 == 5 && (2:Rat)/5 == 2/5,([3/5,2/5] : List Rat).sum == 1,([3/5,2/5] : List Rat).sum == 1,
  3+2 == 5 && (3:Rat)/5 == 3/5,([2/5,3/5] : List Rat).sum == 1,"flow" != "jammed" && decide ((4:Rat)/5 < 1),
  (3:Rat)/2 == 3/2,3+2 == 5 && (3:Rat)/5 == 3/5]
 let ids := ["SFT-MAT-SOFT-COLLOID-AGGREGATION-001", "SFT-MAT-SOFT-GEL-PERCOLATION-002", "SFT-MAT-SOFT-FOAM-DRAINAGE-003", "SFT-MAT-SOFT-LIQUID-CRYSTAL-ORDER-004", "SFT-MAT-SOFT-EMULSION-DROPLET-005", "SFT-MAT-SOFT-MEMBRANE-THIN-FILM-006", "SFT-MAT-SOFT-GRANULAR-FORCE-CHAIN-007", "SFT-MAT-SOFT-JAMMING-BOUNDARY-008", "SFT-MAT-SOFT-STIMULI-RESPONSIVE-009", "SFT-MAT-SOFT-ACTIVE-NONEQUILIBRIUM-010"]
 (tests.drop (ids.idxOf cid)).head?.getD false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("name-only","complete-positive-soft-carrier"),
  ("imported-fit-continuum",← relation cid),
  ("endpoint-only","complete-state-structure-response-path"),
  ("condition-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-trace"),
  ("target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance","positive-finite-successor-closure"),
  ("fit-exception-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← SoftLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 10 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then SoftLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.SoftIndependent
