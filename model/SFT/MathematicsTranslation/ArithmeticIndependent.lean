import SFT.MathematicsTranslation.ArithmeticOperations
import SFT.Chemistry.HandoffSource
namespace SFT.MathematicsTranslation.ArithmeticIndependent
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource

def span (a stop : Nat) := List.range' a (stop-a)
def prime (n : Nat) := decide (n > 1) && !((span 2 n).any fun d => n%d == 0)

def splitFactors (n p : Nat) (hp : 2 ≤ p) : List Nat :=
 if hn : n > 1 then
  if h : p ≤ n then
   if n%p == 0 then p :: splitFactors (n/p) p hp
   else splitFactors n (p+1) (by omega)
  else []
 else []
termination_by (n,n+1-p)
decreasing_by
 · exact Prod.Lex.left _ _ (Nat.div_lt_self (by omega) (by omega))
 · exact Prod.Lex.right _ (by omega)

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

private theorem divisionDepth_agrees (n p : Nat) (hn : 0 < n) (hp : 1 < p)
    (bound : Nat) (le : n ≤ bound) :
    divisionDepth p hp bound n le hn = Arithmetic.valuation n p hn hp := by
  induction bound generalizing n with
  | zero => exact False.elim (Nat.not_le_of_gt hn le)
  | succ k ih =>
    rw [divisionDepth, Arithmetic.valuation_unfold]
    by_cases h : n % p = 0
    · rw [dite_eq_left h, dite_eq_left h, ih, Nat.add_comm 1]
    · rw [dite_eq_right h, dite_eq_right h]

theorem val_agrees (n p : Nat) (hn : 0 < n) (hp : 1 < p) :
    val n p hn hp = Arithmetic.valuation n p hn hp :=
  divisionDepth_agrees n p hn hp n (Nat.le_refl _)

def partitions (n m : Nat) : Nat :=
 if hn : n = 0 then 1
 else ((span m (n+1)).attach.map fun k =>
   if hk : 0 < k.val then partitions (n-k.val) k.val else 0).sum
termination_by n
decreasing_by omega

def cf (a b : Nat) : List Nat :=
 if hb : b = 0 then []
 else let q := a/b
      q :: cf b (a-q*b)
termination_by b
decreasing_by
 have hm := Nat.mod_add_div a b
 have hl := Nat.mod_lt a (show 0 < b by omega)
 rw [Nat.mul_comm b] at hm
 omega

def witness : Nat → Bool
 | 1 => span 1 9 == [1,2,3,4,5,6,7,8]
 | 2 => (((List.range 3).map fun x => ("left",x)) ++ ((List.range 5).map fun x => ("right",x))).length == 8
 | 3 => ((List.range 3).flatMap fun _ => (List.range 4).map fun _ => 1).sum == 12
 | 4 => Nat.gcd 18 24 == 6 && Nat.lcm 18 24 == 72
 | 5 => (17/5,17%5) == (3,2)
 | 6 => (span 2 31).filter prime == [2,3,5,7,11,13,17,19,23,29]
 | 7 => (span 2 101).all fun n => (splitFactors n 2 (by decide)).prod == n
 | 8 => (6:Rat)/8 == 3/4 && (1:Rat)/3 + 1/4 == 7/12
 | 9 => cf 355 113 == [3,7,16]
 | 10 => 17%5 == 2%5 && 18%5 != 2%5
 | 11 => ((span 1 106).filter fun x => (x%3,x%5,x%7) == (2,3,2)) == [23]
 | 12 => val 40 2 (by decide) (by decide) == 3 && val 81 3 (by decide) (by decide) == 4
 | 13 => ((span 1 8).map fun x => (x,8-x)).length == 7 && 3^2+4^2 == 5^2
 | 14 => ((List.range 8).foldl (fun xs _ => xs ++ [xs[xs.length-1]! + xs[xs.length-2]!]) ([1,1] : List Nat)) == [1,1,2,3,5,8,13,21,34,55]
 | 15 => ((List.range 8).map fun n => (((List.range (n+1)).filter fun a => decide (a ≤ n)).map fun _ => 1).sum) == [1,2,3,4,5,6,7,8]
 | 16 => partitions 8 1 == 22 && 2^7 == 128
 | 17 =>
   let d := (span 1 13).filter fun x => 12%x == 0
   (d.length,d.sum,((span 1 13).filter fun x => Nat.gcd x 12 == 1).length) == (6,28,4)
 | 18 => ((span 2 101).filter prime).length == 25 && (span 2 51).all fun n => (span (n+1) (2*n)).any prime
 | _ => false

def relations : List String := ["generated-one-successor-trace", "complete-disjoint-junction", "complete-pair-cell-product", "complete-divisor-common-return-ledger", "maximal-complete-groups-held-remainder", "only-one-and-self-complete-divisors", "least-divisor-prime-factor-trace", "reduced-parts-common-refinement", "finite-quotient-remainder-expansion", "same-held-remainder-class", "least-common-period-compatible-residue", "counted-prime-factor-depth", "complete-positive-whole-solution-census", "initial-record-rule-successor-sequence", "coefficient-support-composition", "complete-partition-composition-census", "complete-divisor-derived-functions", "finite-prime-census-successor-enclosures"]
def axes (relation : String) : List (String × String) := [("untraced-number-symbol","generated-positive-finite-carrier"), ("imported-named-operation",relation), ("ambiguous-representation","canonical-held-identity"), ("selected-examples","complete-declared-census"), ("outcome-or-authority","root-bound-forward-forcing"), ("unrecorded-comparison","post-registry-exact-observation"), ("fixed-table-only","finite-successor-certificate"), ("fit-exception-extra-rule","dated-complete-no-extra-rule")]

def surface (relation : String) : List String × String :=
 let ds := axes relation
 let forms := ds.foldl (fun acc p => acc.flatMap fun xs => [xs ++ [p.1],xs ++ [p.2]]) ([[]] : List (List String))
 (forms.map (String.intercalate "__"),String.intercalate "__" (ds.map Prod.snd))

-- Python dictionary construction retains the last decision for each key.
def put (ds : List (String × Bool)) (k : String) (b : Bool) :=
 (k,b) :: ds.filter (fun p => p.1 != k)

def reconstruct (cid : String) (sealedDoc : Value) : Except String (Value × Nat) := do
 let some i := ((cid.splitOn "-").getLast?.getD "").toNat? | throw "invalid claim suffix"
 let some relation := relations[if i == 0 then relations.length-1 else i-1]? | throw "relation index out of range"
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
 let cert := Value.object [("candidate_count",.integer (.ofNat ids.length)),
   ("unique_survivor_count",.integer (.ofNat unique)),("exact_arithmetic_witness",.boolean w)]
 let result := Value.object [("passed",.boolean passed),("validated_seal_hash",← field sealedDoc "seal_hash"),
   ("recomputed_from_declared_inputs",.boolean true),("certificate",cert)]
 return (result,if passed then 0 else 1)

end SFT.MathematicsTranslation.ArithmeticIndependent
