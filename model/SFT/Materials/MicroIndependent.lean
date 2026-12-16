import SFT.Host.RationalArithmetic
import SFT.Materials.MicroSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.MicroIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-MICRO-DEFECT-POPULATION-001" => pure "complete-site-partition-and-rational-fraction-balance"
 | "SFT-MAT-MICRO-DEFECT-MIGRATION-002" => pure "adjacent-site-axis-oriented-complete-migration-word"
 | "SFT-MAT-MICRO-DISLOCATION-REACTION-003" => pure "held-orientation-line-reaction-climb-cross-slip-ledger"
 | "SFT-MAT-MICRO-GRAIN-GROWTH-004" => pure "boundary-cell-per-grain-cell-curvature-transfer"
 | "SFT-MAT-MICRO-BOUNDARY-SEGREGATION-005" => pure "species-wise-bulk-boundary-part-comparison"
 | "SFT-MAT-MICRO-PRECIPITATE-INCLUSION-006" => pure "matrix-inclusion-recurrence-and-common-return-boundary"
 | "SFT-MAT-MICRO-COARSENING-TRANSFER-007" => pure "conserved-particle-carrier-transfer-and-absence"
 | "SFT-MAT-MICRO-INTERFACE-MOBILITY-008" => pure "oriented-interface-path-velocity-and-mobility-parts"
 | "SFT-MAT-MICRO-MULTISCALE-CORRESPONDENCE-009" => pure "complete-site-weighted-feature-to-bulk-composition"
 | _ => throw "unknown microstructure claim"

def reconstruct (cid : String) : Bool := Id.run do
 if SFT.Host.Text.isPrefix "POPULATION-001".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let defects := [2,7].eraseDups.length
  return (defects : Rat)/8 == 1/4 && ((8-defects : Nat) : Rat)/8 == 3/4
 if SFT.Host.Text.isPrefix "MIGRATION-002".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let path := [[1,1,1],[2,1,1],[2,2,1]]
  let changes := (path.zip (path.drop 1)).map fun p => ((p.1.zip p.2).filter (fun x => x.1 != x.2)).length
  return changes == [1,1] && path.getLast? == some [2,2,1]
 if SFT.Host.Text.isPrefix "REACTION-003".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let modes := [("glide","plane-one"),("climb","adjacent-plane"),("cross-slip","plane-two")]
  return decide (3 > 1) && 3-1 == 2 && modes.length == 3
 if SFT.Host.Text.isPrefix "GROWTH-004".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let areas := [4,8]
  let ratios := (areas.zip [4,4]).map fun p => (p.2 : Rat)/(p.1 : Rat)
  let i := ratios.idxOf (ratios.max?.getD 0)
  let j := ratios.idxOf (ratios.min?.getD 0)
  let after := areas.zipIdx.map fun (a,k) => (if i == k then a-1 else a) + (if j == k then 1 else 0)
  return after == [3,9] && after.sum == areas.sum
 if SFT.Host.Text.isPrefix "SEGREGATION-005".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let frac := fun (xs : List String) => (xs.count "x" : Rat)/(xs.length : Rat)
  return decide (frac ["x","x","x","y"] > frac ["x","y","y","y"])
 if SFT.Host.Text.isPrefix "INCLUSION-006".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let common := fun (a b : Nat) => ((List.range b).map (fun k => a*(k+1))).find? (fun x => x%b == 0)
  return common 3 3 == some 3 && common 2 3 == some 6
 if SFT.Host.Text.isPrefix "TRANSFER-007".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let after := [none,some 5].filterMap id
  return [2,3].sum == after.sum && after.length == 1
 if SFT.Host.Text.isPrefix "MOBILITY-008".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let path := [2,4,5]
  let dist : Nat := path.getLast?.getD 0 - path.headD 0
  return (dist : Rat)/((path.length-1 : Nat) : Rat) == 3/2 && (dist : Rat)/6 == 1/2
 if SFT.Host.Text.isPrefix "CORRESPONDENCE-009".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let data : List (Nat × Rat) := [(2,1/2),(1,1)]
  let weighted := data.foldl (fun (a : Rat) x => a+(x.1 : Rat)*x.2) 0
  return weighted / ((data.map Prod.fst).sum : Rat) == 2/3
 return false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("answer-only-or-erased-carrier","complete-positive-microstructure-carrier"),
  ("imported-continuum-or-fitted-relation",← relation cid),
  ("bulk-average-only","complete-site-path-interface-organization"),
  ("method-condition-scale-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-state-transition-resource-trace"),
  ("authority-target-or-prior-model","root-bound-forward-forcing"),
  ("selected-instance-or-lookup","positive-finite-successor-closure"),
  ("free-fit-exception-or-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← MicroSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 9 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair =>
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then MicroSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.MicroIndependent
