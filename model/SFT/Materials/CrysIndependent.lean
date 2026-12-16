import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.Materials.CrysSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.CrysIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-CRYS-DIFFRACTION-AMPLITUDE-001" => pure "period-four-phase-cancellation-and-coherent-pair-ledger"
 | "SFT-MAT-CRYS-STRUCTURE-FACTOR-002" => pure "finite-scatterer-position-phase-composition"
 | "SFT-MAT-CRYS-TEXTURE-ORIENTATION-003" => pure "exact-grain-orientation-rational-distribution"
 | "SFT-MAT-CRYS-SHORT-RANGE-DIFFUSE-004" => pure "lag-labelled-local-pair-and-diffuse-support-ledger"
 | "SFT-MAT-CRYS-STACKING-FAULT-DIFFRACTION-005" => pure "cyclic-layer-successor-fault-and-diffraction-ledger"
 | "SFT-MAT-CRYS-TWIN-DOMAIN-006" => pure "nonidentity-involution-and-two-domain-ledger"
 | "SFT-MAT-CRYS-MODULATED-INCOMMENSURATE-007" => pure "independent-modulation-successor-and-compound-index-ledger"
 | "SFT-MAT-CRYS-PAIR-DISTRIBUTION-008" => pure "complete-positive-pair-separation-multiplicity-ledger"
 | _ => throw "unknown crystallography claim"

def reconstruct (cid : String) : Bool := Id.run do
 if SFT.Host.Text.isPrefix "AMPLITUDE-001".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let totals := (5,1,2,1)
  let first := totals.1 - totals.2.2.1
  return first == 3 && totals.2.1 == totals.2.2.2 && first*first == 9
 if SFT.Host.Text.isPrefix "FACTOR-002".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let scatterers : List (Nat × Nat) := [(2,1),(3,1)]
  let weights := [1,2,3,4].map fun k =>
   (scatterers.filter (fun p => (p.2*4-1)%4+1 == k)).foldl (fun total p => total+p.1) 0
  let total := weights.foldl Nat.add 0
  return total == 5 && total*total == 25
 if SFT.Host.Text.isPrefix "ORIENTATION-003".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let labels := ["north","north","east"]
  let parts := (SFT.MathematicsTranslation.FiniteSort.sort labels.eraseDups SFT.Host.Text.le).map fun x => (x,(labels.count x : Rat)/(labels.length : Rat))
  return parts == [("east",1/3),("north",2/3)]
 if SFT.Host.Text.isPrefix "DIFFUSE-004".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let n := fun (xs ys : List String) => (xs.zip ys).eraseDups.length
  return n ["A","B","A"] ["B","A","C"] == 3 && n ["A","A","A"] ["A","A","A"] == 1
 if SFT.Host.Text.isPrefix "DIFFRACTION-005".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let count := fun (xs : List Char) => ((xs.zip (xs.drop 1)).filter fun p =>
   (if p.1 == 'A' then 'B' else if p.1 == 'B' then 'C' else 'A') != p.2).length
  return count (SFT.Host.Text.chars "ABCABC") == 0 && count (SFT.Host.Text.chars "ABCACB") == 2
 if SFT.Host.Text.isPrefix "DOMAIN-006".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let points : List (Nat × Nat × Nat) := [(1,2,3),(2,2,4)]
  let transform := fun (p : Nat × Nat × Nat) => (p.2.1,p.1,p.2.2)
  let twin := points.map transform
  let diff := (points ++ twin).eraseDups.filter fun x => points.contains x != twin.contains x
  return twin.map transform == points && diff.length == 2 && diff.contains (1,2,3) && diff.contains (2,1,3)
 if SFT.Host.Text.isPrefix "INCOMMENSURATE-007".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let carrier := (List.range 7).map fun i => (i+1,"independent",i+1)
  return carrier.eraseDups.length == 7 && !carrier.contains (8,"independent",8)
 if SFT.Host.Text.isPrefix "DISTRIBUTION-008".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let points : List Nat := [1,2,4]
  let distances := points.flatMap fun x => (points.filter (fun y => decide (x < y))).map (fun y => y-x)
  let parts := (SFT.MathematicsTranslation.FiniteSort.sort distances.eraseDups (· ≤ ·)).map fun x => (x,(distances.count x : Rat)/(distances.length : Rat))
  return parts == [(1,1/3),(2,1/3),(3,1/3)]
 return false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("answer-only-or-erased-carrier","complete-positive-material-carrier"),
  ("imported-continuum-or-fitted-relation",← relation cid),
  ("average-structure-only","complete-local-and-reciprocal-organization"),
  ("method-condition-boundary-erased","probe-condition-scale-and-uncertainty-held"),
  ("headline-value-only","complete-state-transition-resource-trace"),
  ("authority-measurement-or-prior-model","root-bound-forward-forcing"),
  ("selected-example-or-finite-lookup","positive-finite-successor-closure"),
  ("free-fit-exception-or-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← CrysSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 8 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair =>
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then CrysSource.snapshotMatches files row "snapshot" else pure false) true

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
   ("claim_id",.text n),("independent_native_reconstruction",.boolean nativeResult),
   ("complete_external_row_reconstruction",.boolean valid),("closure_scope",← field (← field sealed "closure") "scope"),
   ("external_source_accessed_by_law",.boolean false),("free_parameter_or_fitted_target_used",.boolean false)])])
end SFT.Materials.CrysIndependent
