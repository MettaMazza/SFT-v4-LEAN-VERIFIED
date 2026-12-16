import SFT.MathematicsTranslation.ArithmeticOperations
import SFT.Host.RationalArithmetic
import SFT.Host.DecimalText
import SFT.Chemistry.HandoffSource
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AlextIndependent
open scoped SFT.Host.ListIteration SFT.Host.RationalArithmetic
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

private def divisionDepth (p : Nat) (hp : 1 < p) : (bound n : Nat) → n ≤ bound → 0 < n → Nat
  | 0, _, le, pos => False.elim (Nat.not_le_of_gt pos le)
  | k+1, n, le, pos =>
    if h : n % p = 0 then
      divisionDepth p hp k (n/p)
        (Nat.le_of_lt_succ (Nat.lt_of_lt_of_le (Arithmetic.exactQuotientSmaller pos hp h) le))
        (Arithmetic.quotientPositive pos hp h) + 1
    else 0

def val (n p : Nat) (hn : n > 0) (hp : p > 1) : Nat :=
  divisionDepth p hp n n (Nat.le_refl _) hn

private def power : Rat → Nat → Rat
 | _, 0 => 1
 | x, k+1 => power x k * x
local instance : Pow Rat Nat := ⟨power⟩
def witness : Nat → Bool
 | 1 => decide (((7:Rat)/5)^2 < 2 ∧ (2:Rat) < ((3:Rat)/2)^2)
 | 2 => decide (((5:Rat)/4)^3 < 2 ∧ (2:Rat) < ((4:Rat)/3)^3)
 | 3 => (1+2,1+1) == (3,2)
 | 4 => (List.range' 1 4).all fun a => (List.range' 1 4).any fun b => (a*b)%5 == 1
 | 5 => ([1,2,4].map fun x => (x*x)%7) == [1,4,2]
 | 6 => ((List.range 5).map fun k => (1+k)%5) == [1,2,3,4,0]
 | 7 => (1*1,1*1,1*1+1*1) == (1,1,2)
 | 8 => decide ((4:Rat)/3 < (7:Rat)/5)
 | 9 => val 81 3 (by decide) (by decide) == 4
 | 10 => !((List.range' 1 20).any fun b => (List.range' 1 40).any fun a => ((a:Rat)/b)^2 == 2)
 | _ => false

def relations : List String := ["positive-polynomial-side-order-swap", "exact-algebraic-balance-enclosure", "finite-basis-reduction-tower", "finite-label-field-table", "root-label-automorphism-orbit", "periodic-phase-label-cycle", "held-orthogonal-pair-arithmetic", "disjoint-rational-enclosure-order", "prime-power-closeness-depth", "explicit-unrepresented-scalar-boundary"]
def axes (relation : String) : List (String × String) := [("imported-scalar-field","generated-exact-structure"), ("named-theorem-result",relation), ("decimal-or-symbol-only","defining-balance-and-record"), ("selected-example","complete-declared-product"), ("outcome-selected","root-bound-forward-forcing"), ("preopened-target","post-registry-exact-observation"), ("fixed-table-only","finite-successor-or-explicit-boundary"), ("fit-exception-extra-rule","dated-complete-no-extra-rule")]

def surface (relation : String) : List String × String :=
 let ds := axes relation
 let forms := ds.foldl (fun acc p => acc.flatMap fun xs => [xs ++ [p.1],xs ++ [p.2]]) ([[]] : List (List String))
 (forms.map (SFT.Host.Text.intercalate "__"),SFT.Host.Text.intercalate "__" (ds.map Prod.snd))

-- Python dictionary construction retains the last decision for each key.
def put (ds : List (String × Bool)) (k : String) (b : Bool) :=
 (k,b) :: ds.filter (fun p => p.1 != k)

def reconstruct (cid : String) (sealedDoc : Value) : Except String (Value × Nat) := do
 let some i := SFT.Host.DecimalText.parse (((SFT.Host.Text.chars cid).reverse.takeWhile (· != '-')).reverse) | throw "invalid claim suffix"
 let some relation := (relations.drop (if i == 0 then relations.length-1 else i-1)).head? | throw "relation index out of range"
 let (ids,survivor) := surface relation
 let received ← (← rows (← field sealedDoc "census") "candidates").mapM fun r => str r "candidate_id"
 let mut decisions : List (String × Bool) := []
 for r in ← rows sealedDoc "decisions" do
  decisions := put decisions (← str r "candidate_id") (truthy (← field r "survives"))
 let expected := ids.foldl (fun ds k => put ds k (k == survivor)) []
 let unique := (expected.filter Prod.snd).length
 let equal := decisions.length == expected.length && expected.all fun p => decisions.contains p
 let cs ← rows sealedDoc "controls"
 let mut good := true
 for c in cs do
  if good then good := truthy (← field c "passed")
 let scope ← str (← field sealedDoc "closure") "scope"
 let w := witness i
 let passed := received == ids && received.length == received.eraseDups.length && received.length == 256 &&
   equal && unique == 1 && cs.length == 4 && good && scope == "depth_independent" && w
 let cert := Value.object [("candidate_count",.integer (.ofNat 256)),
   ("unique_survivor_count",.integer (.ofNat 1)),("exact_algebraic_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.AlextIndependent
