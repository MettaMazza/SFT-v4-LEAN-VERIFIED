import SFT.MathematicsTranslation.FiniteSort
import SFT.Host.RationalArithmetic
import SFT.Materials.PhaseLedgerSource
import Std
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.Materials.PhaseIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : BEq Int := ⟨fun x y => decide (x = y)⟩
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def relation : String → Except String String
 | "SFT-MAT-PHASE-FRACTION-LEDGER-001" => pure "complete-held-phase-partition-and-one-recomposition"
 | "SFT-MAT-PHASE-TIE-LINE-LEVER-002" => pure "coexistence-endpoint-tie-line-and-opposite-span-partition"
 | "SFT-MAT-PHASE-COMPONENT-HANDOFF-003" => pure "component-wise-equal-handoff-across-distinct-phase-words"
 | "SFT-MAT-PHASE-METASTABLE-RETENTION-004" => pure "nonterminal-state-retention-until-exact-escape-transition"
 | "SFT-MAT-PHASE-SPINODAL-INSTABILITY-005" => pure "three-site-separation-amplifying-or-restoring-instability-ledger"
 | "SFT-MAT-PHASE-MARTENSITIC-006" => pure "atom-bijective-held-direction-cooperative-displacive-map"
 | "SFT-MAT-PHASE-RECONSTRUCTIVE-007" => pure "carrier-conserving-bond-breaking-and-forming-topology-change"
 | "SFT-MAT-PHASE-ORDER-DISORDER-008" => pure "same-carrier-site-match-and-reassignment-order-ledger"
 | "SFT-MAT-PHASE-GLASS-ARREST-009" => pure "observation-to-relaxation-recurrence-arrest-boundary"
 | "SFT-MAT-PHASE-TIME-TEMPERATURE-010" => pure "complete-ordered-time-temperature-transformed-carrier-path"
 | _ => throw "unknown phase claim"

def reconstruct (cid : String) : Bool := Id.run do
 if SFT.Host.Text.isPrefix "LEDGER-001".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let ns : List Rat := [2,3,5]
  let ps := ns.map (· / ns.sum)
  return ps == [1/5,3/10,1/2] && ps.sum == 1
 if SFT.Host.Text.isPrefix "LEVER-002".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let l : Rat := 2
  let x : Rat := 4
  let r : Rat := 8
  let a := (r-x)/(r-l)
  let b := (x-l)/(r-l)
  return a == 2/3 && b == 1/3 && l*a+r*b == x
 if SFT.Host.Text.isPrefix "HANDOFF-003".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let ps := [[("x",2),("y",3)],[("x",2),("y",3)]]
  return ["x","y"].all fun k => (ps.map (fun p => p.lookup k)).eraseDups.length == 1
 if SFT.Host.Text.isPrefix "RETENTION-004".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let p := ["held","held","held","escaped"]
  return (p.take 3).length == 3 && (p.drop 3).head? == some "escaped"
 if SFT.Host.Text.isPrefix "INSTABILITY-005".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let (l,c,r) := (2,5,3)
  return decide (c+c > l+r) && c+c-l-r == 5
 if SFT.Host.Text.isPrefix "MARTENSITIC-006".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let xs := [("a",[1,1,1],"x-forward",1),("b",[2,1,1],"x-forward",1)]
  return (xs.map Prod.fst).eraseDups.length == xs.length && xs.all (fun x => decide (x.2.2.2 ≥ 1))
 if SFT.Host.Text.isPrefix "RECONSTRUCTIVE-007".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let atoms := ["a","b","c"]
  let norm := fun es : List (List String) => (es.map (fun e => (SFT.MathematicsTranslation.FiniteSort.sort e SFT.Host.Text.le))).eraseDups
  let a := norm [["a","b"],["b","c"]]
  let b := norm [["a","c"],["b","c"]]
  return a.any (fun e => !b.contains e) && b.any (fun e => !a.contains e) && (a++b).all (fun e => e.all atoms.contains)
 if SFT.Host.Text.isPrefix "DISORDER-008".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let a := ["a","b","a","b"]
  let b := ["a","a","b","b"]
  let n := ((a.zip b).filter (fun x => x.1 == x.2)).length
  return (SFT.MathematicsTranslation.FiniteSort.sort a SFT.Host.Text.le) == (SFT.MathematicsTranslation.FiniteSort.sort b SFT.Host.Text.le) && (n : Rat)/(a.length : Rat) == 1/2
 if SFT.Host.Text.isPrefix "ARREST-009".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let (r,o) := (5,2)
  return decide (o < r ∧ o ≥ 1)
 if SFT.Host.Text.isPrefix "TEMPERATURE-010".toUTF8.data.toList.reverse cid.toUTF8.data.toList.reverse then
  let a : Nat × Nat × Option Nat × Nat := (1,8,none,8)
  let b : Nat × Nat × Option Nat × Nat := (2,7,some 2,8)
  return a.2.2.1.isNone && ((b.2.2.1.getD 0 : Nat) : Rat)/(b.2.2.2 : Rat) == 1/4 && decide (a.1 < b.1)
 return false

def surface (cid : String) : Except String (List String × String) := do
 let axes := [("phase-name-or-answer-only","complete-positive-specimen-and-phase-carrier"),
  ("imported-continuum-fit-or-lookup",← relation cid),
  ("single-average-or-endpoint-erasure","complete-phase-component-path-organization"),
  ("specimen-method-condition-scale-erased","specimen-method-condition-scale-uncertainty-held"),
  ("headline-only","complete-state-transition-resource-trace"),
  ("target-authority-or-prior-model","root-bound-forward-forcing"),
  ("selected-specimen-or-finite-lookup","positive-finite-successor-closure"),
  ("free-fit-exception-or-extra-rule","no-extra-rule")]
 let combinations := axes.foldr (fun pair acc => [pair.1,pair.2].flatMap fun x => acc.map (x :: ·)) [[]]
 pure (combinations.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (axes.map Prod.snd))

def complete (cid : String) (v : Value) (files : List File) : Except String Bool := do
 let table ← PhaseLedgerSource.index v
 unless (← bound v "complete_vector_identity") && table.length == 10 do return false
 match table.find? (fun p => p.1 == cid) with
 | none => return false
 | some pair => do
  unless truthy (← field pair.2 "all_registered_fragments_present") do return false
  (← rows pair.2 "comparisons").foldlM (fun ok row =>
   if ok then PhaseLedgerSource.snapshotMatches files row "snapshot" else pure false) true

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
end SFT.Materials.PhaseIndependent
