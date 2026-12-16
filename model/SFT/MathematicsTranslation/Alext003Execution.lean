import SFT.Host.IntegerEquality
import SFT.Host.NaturalRatLaws
import SFT.MathematicsTranslation.Alext003
import SFT.MathematicsTranslation.Binding1711
import SFT.MathematicsTranslation.AlextExecution
import SFT.MathematicsTranslation.ProductLaws

set_option backward.match.sparseCases false
namespace SFT.MathematicsTranslation.Alext003Execution
open Alext.Entry003

def binding := binding1711
def specification := spec

set_option maxRecDepth 12000
set_option maxHeartbeats 4000000

theorem independentObservation : AlextIndependent.witness 3 = true := by decide +kernel

theorem exactObservation : observed = true := by decide +kernel

def joinedCheck : Bool :=
  match candidateRecords spec, survivorId spec with
  | .ok rs, .ok id => artifactPass rs id
  | _, _ => false

theorem distinctNamesAndOneSurvivor : joinedCheck = true := by decide +kernel

theorem declaredSize : coordinateCount spec.dimensions = 256 := by decide +kernel

theorem generatedSize : (product spec.dimensions).length = 256 :=
  (product_cardinality _).trans declaredSize

theorem fullDomain (cs : Coordinates) :
    cs ∈ product spec.dimensions ↔ Generated spec.dimensions cs :=
  product_exact _ _

theorem oneAdmitted : ∃ cs, Admitted spec.dimensions cs ∧ ∀ ys, Admitted spec.dimensions ys → ys = cs := by
  let cs : Coordinates := [("carrier","generated-exact-structure"), ("relation","finite-basis-reduction-tower"), ("identity","defining-balance-and-record"), ("enumeration","complete-declared-product"), ("provenance","root-bound-forward-forcing"), ("observation","post-registry-exact-observation"), ("generality","finite-successor-or-explicit-boundary"), ("extension","dated-complete-no-extra-rule")]
  have h : Admitted spec.dimensions cs := by
    dsimp only [cs, spec, Alext.dimensions]
    refine Admitted.step (c := ⟨"generated-exact-structure",true,"The carrier is a finite exact structure."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-basis-reduction-tower",true,"The relation is explicitly constructed."⟩) rfl ?_
    refine Admitted.step (c := ⟨"defining-balance-and-record",true,"Defining identities and records are complete."⟩) rfl ?_
    refine Admitted.step (c := ⟨"complete-declared-product",true,"Every declared alternative is enumerated."⟩) rfl ?_
    refine Admitted.step (c := ⟨"root-bound-forward-forcing",true,"The law reaches the premise-free root."⟩) rfl ?_
    refine Admitted.step (c := ⟨"post-registry-exact-observation",true,"Observation opens after registry freeze."⟩) rfl ?_
    refine Admitted.step (c := ⟨"finite-successor-or-explicit-boundary",true,"Generality or its limit is explicit."⟩) rfl ?_
    refine Admitted.step (c := ⟨"dated-complete-no-extra-rule",true,"Only lawful versioned extension is allowed."⟩) rfl ?_
    exact Admitted.empty
  exact ⟨cs,h,fun _ ht => admitted_unique ht h⟩

end SFT.MathematicsTranslation.Alext003Execution

namespace SFT.MathematicsTranslation.Alext
open SFT.Host.IntegerEquality SFT.Host.NatFraction SFT.Foundation.FractionReduction
open scoped SFT.Host.RationalArithmetic
set_option maxHeartbeats 3000000
private theorem nleft (x y z : Nat) : x+(y+z) = y+(x+z) := by
 rw [← Nat.add_assoc,Nat.add_comm x y,Nat.add_assoc]
private theorem ndis (x y z : Nat) : (x+y)*z = x*z+y*z := by
 rw [Nat.mul_comm, Nat.mul_add, Nat.mul_comm z x,Nat.mul_comm z y]
private theorem ia (a b c : Int) : (a+b)+c = a+(b+c) := by
 induction a using differenceCases
 induction b using differenceCases
 induction c using differenceCases
 conv => congr <;> simp only [addParts,Nat.add_assoc]
private theorem ic (a b : Int) : a+b = b+a := by
 induction a using differenceCases
 induction b using differenceCases
 conv => congr <;> simp only [addParts,Nat.add_comm]
private theorem il (x y z : Int) : x+(y+z) = y+(x+z) := by
 rw [← ia,ic x y,ia]
private theorem im (a b : Int) : a*b = b*a := by
 induction a using differenceCases
 induction b using differenceCases
 conv => congr <;> simp only [times,Nat.mul_comm,Nat.add_comm]
private theorem it (a b c : Int) : a*b*c = a*(b*c) := by
 induction a using differenceCases
 induction b using differenceCases
 induction c using differenceCases
 conv => congr <;> simp only [times,Nat.mul_add,ndis,mulAssoc,Nat.add_assoc,Nat.add_comm,nleft]
private theorem isw (x y z : Int) : x*(y*z) = y*(x*z) := by
 rw [← it,im x y,it]
private theorem idis (a b c : Int) : a*(b+c) = a*b+a*c := by
 induction a using differenceCases
 induction b using differenceCases
 induction c using differenceCases
 conv => congr <;> simp only [times,addParts,Nat.mul_add,Nat.add_assoc,Nat.add_comm,nleft]
private theorem idisR (a b c : Int) : (a+b)*c = a*c+b*c := by
 rw [im,idis, im c a, im c b]

private theorem absScale (i : Int) (d : Nat) : (i * (d:Int)).natAbs = i.natAbs*d := by
 cases i with
 | ofNat => rfl
 | negSucc n =>
   change (Int.negOfNat ((n+1)*d)).natAbs = (n+1)*d
   cases (n+1)*d <;> rfl

private theorem cancelI (a b : Int) (d : Nat) (hd : 0 < d)
    (h : a*(d:Int) = b*(d:Int)) : a = b := by
 have e := congrArg Int.natAbs h
 rw [absScale,absScale,Nat.mul_comm a.natAbs,Nat.mul_comm b.natAbs] at e
 have s := Nat.eq_of_mul_eq_mul_left hd e
 have diff (n k : Nat) (r : Int.ofNat (n*d) = Int.negOfNat ((k+1)*d)) : False := by
   have hp := Nat.mul_pos (Nat.succ_pos k) hd
   cases eq : (k+1)*d with
   | zero => rw [eq] at hp; cases hp
   | succ u => rw [eq] at r; cases r
 cases a with
 | ofNat n =>
   cases b with
   | ofNat m => exact congrArg Int.ofNat s
   | negSucc k => exact False.elim (diff n k h)
 | negSucc n =>
   cases b with
   | ofNat m => exact False.elim (diff m n h.symm)
   | negSucc k => exact congrArg Int.negSucc (Nat.succ.inj s)
private theorem commonScale (s m n : Nat) (hs : 0<s) (h : m.Coprime n) :
    Nat.gcd (s*m) (s*n) = s := by
  let g := Nat.gcd (s*m) (s*n)
  obtain ⟨t, ht⟩ := commonDivisorDividesGcd s (s*m) (s*n) ⟨m,rfl⟩ ⟨n,rfl⟩
  change g = s*t at ht
  have divide (a : Nat) (ha : g ∣ s*a) : t ∣ a := by
    obtain ⟨u,hu⟩ := ha
    rw [ht,mulAssoc] at hu
    exact ⟨u,Nat.eq_of_mul_eq_mul_left hs hu⟩
  have divisors := gcdDivides (s*m) (s*n)
  have dv := commonDivisorDividesGcd t m n (divide m divisors.1) (divide n divisors.2)
  change Nat.gcd m n = 1 at h
  rw [h] at dv
  obtain ⟨k,hk⟩ := dv
  rw [factorOfOne _ _ hk.symm,Nat.mul_one] at ht
  exact ht

private def Rep (x : Rat) (n : Int) (d : Nat) : Prop :=
  ∃ s : Nat, 0 < s ∧ x.num * (s:Int) = n ∧ x.den * s = d
private theorem intOne (x : Int) : x * (1:Nat) = x := by
  cases x with
  | ofNat n => exact congrArg Int.ofNat (Nat.mul_one n)
  | negSucc n =>
    change Int.negOfNat ((n+1)*1) = _
    rw [Nat.mul_one]; rfl
private theorem here (x : Rat) : Rep x x.num x.den :=
 ⟨1, Nat.zero_lt_one, intOne _, Nat.mul_one _⟩
private theorem castProd (a b : Nat) : ((a*b:Nat):Int) = (a:Int)*(b:Int) := rfl
private theorem normalizeRep (n : Int) (d : Nat) (hd : 0 < d) :
    Rep (signedRatio n d) n d := by
  cases d with
  | zero => cases hd
  | succ d =>
    have pos (m : Nat) : Rep (ratio m (d+1)) (Int.ofNat m) (d+1) := by
      obtain ⟨g,ng,e,f,u⟩ := ratioComponents m d
      refine ⟨g,Nat.pos_of_ne_zero ng,?_,(Nat.mul_comm _ _).trans f⟩
      rw [u]
      exact congrArg Int.ofNat ((Nat.mul_comm _ _).trans e)
    cases n with
    | ofNat m => exact pos m
    | negSucc m =>
      obtain ⟨g,h,e,f⟩ := pos (m+1)
      refine ⟨g,h,?_,f⟩
      have neg (i : Int) (k : Nat) : (-i) * (k:Int) = -(i * (k:Int)) := by
        cases i with
        | ofNat n =>
          cases n with
          | zero => change Int.ofNat (0*k) = -Int.ofNat (0*k); rw [Nat.zero_mul]; rfl
          | succ n => rfl
        | negSucc n => exact (Int.neg_neg (Int.ofNat ((n+1)*k))).symm
      exact (neg _ _).trans (congrArg Neg.neg e)

private theorem reduceRep (x : Rat) (n : Int) (d : Nat) (hx : Rep x n d) :
    signedRatio n d = x := by
  obtain ⟨s,hs,rfl,rfl⟩ := hx
  obtain ⟨t,ht,p,q⟩ := normalizeRep (x.num*(s:Int)) (x.den*s)
    (Nat.mul_pos (Nat.pos_of_ne_zero x.den_nz) hs)
  let y := signedRatio (x.num*(s:Int)) (x.den*s)
  change y.num*(t:Int) = x.num*(s:Int) at p
  change y.den*t = x.den*s at q
  have e := congrArg Int.natAbs p
  rw [absScale,absScale,Nat.mul_comm _ t,Nat.mul_comm _ s] at e
  rw [Nat.mul_comm _ t,Nat.mul_comm _ s] at q
  have ts : t = s := by
    calc
      t = Nat.gcd (t*y.num.natAbs) (t*y.den) := (commonScale _ _ _ ht y.reduced).symm
      _ = Nat.gcd (s*x.num.natAbs) (s*x.den) := by rw [e,q]
      _ = s := commonScale _ _ _ hs x.reduced
  cases ts
  exact Rat.ext (cancelI _ _ _ ht p) (Nat.eq_of_mul_eq_mul_left ht q)
private theorem eqRep {x y : Rat} {n : Int} {d : Nat} (a : Rep x n d) (b : Rep y n d) : x = y :=
 (reduceRep _ _ _ a).symm.trans (reduceRep _ _ _ b)
private theorem rescale {x : Rat} {n : Int} {d : Nat} (h : Rep x n d) (s : Nat) (hs : 0 < s) :
    Rep x (n*(s:Int)) (d*s) := by
  obtain ⟨k,hk,rfl,rfl⟩ := h
  exact ⟨k*s,Nat.mul_pos hk hs,(it x.num (k:Int) (s:Int)).symm,(mulAssoc _ _ _).symm⟩
private theorem nl (x y z : Nat) : x*(y*z) = y*(x*z) := by
 rw [← mulAssoc,Nat.mul_comm x y,mulAssoc]
private theorem mulRep {x y : Rat} {n m : Int} {d e : Nat} (a : Rep x n d) (b : Rep y m e) :
    Rep (x*y) (n*m) (d*e) := by
 obtain ⟨s,hs,rfl,rfl⟩ := a
 obtain ⟨t,ht,rfl,rfl⟩ := b
 have h : Rep (x*y) (x.num*y.num) (x.den*y.den) :=
   normalizeRep _ _ (Nat.mul_pos (Nat.pos_of_ne_zero x.den_nz) (Nat.pos_of_ne_zero y.den_nz))
 have u := rescale h (s*t) (Nat.mul_pos hs ht)
 rw [castProd,it,isw y.num (s:Int),← it x.num, mulAssoc,nl y.den s,← mulAssoc x.den] at u
 exact u
private theorem addRep {x y : Rat} {n m : Int} {d e : Nat} (a : Rep x n d) (b : Rep y m e) :
    Rep (x+y) (n*(e:Int)+m*(d:Int)) (d*e) := by
 obtain ⟨s,hs,rfl,rfl⟩ := a
 obtain ⟨t,ht,rfl,rfl⟩ := b
 have h : Rep (x+y) (x.num*(y.den:Int)+y.num*(x.den:Int)) (x.den*y.den) :=
   normalizeRep _ _ (Nat.mul_pos (Nat.pos_of_ne_zero x.den_nz) (Nat.pos_of_ne_zero y.den_nz))
 have u := rescale h (s*t) (Nat.mul_pos hs ht)
 rw [castProd,idisR,it,isw (y.den:Int) (s:Int),← it x.num,it y.num,
     im (s:Int) (t:Int),isw (x.den:Int) (t:Int),← it y.num,
     mulAssoc,nl y.den s,← mulAssoc x.den] at u
 exact u
private theorem ma (a b c : Rat) : a*b*c = a*(b*c) := by
 have h := mulRep (mulRep (here a) (here b)) (here c)
 rw [it,mulAssoc] at h
 exact eqRep h (mulRep (here a) (mulRep (here b) (here c)))
private theorem mc (a b : Rat) : a*b = b*a := by
 have h := mulRep (here a) (here b)
 rw [im,Nat.mul_comm] at h
 exact eqRep h (mulRep (here b) (here a))
private theorem ac (a b : Rat) : a+b = b+a := by
 have h := addRep (here a) (here b)
 rw [ic,Nat.mul_comm] at h
 exact eqRep h (addRep (here b) (here a))
private theorem aa (a b c : Rat) : a+b+c = a+(b+c) := by
 have l := addRep (addRep (here a) (here b)) (here c)
 have r := addRep (here a) (addRep (here b) (here c))
 conv at l => arg 2; simp only [castProd,idis,idisR,it,im,isw,ia,ic,il]
 conv at r => arg 2; simp only [castProd,idis,idisR,it,im,isw,ia,ic,il]
 rw [mulAssoc] at l
 exact eqRep l r
private theorem al (a b c : Rat) : a+(b+c) = b+(a+c) := by
 rw [← aa,ac a b,aa]
private theorem md (a b c : Rat) : a*(b+c) = a*b+a*c := by
 have l := rescale (mulRep (here a) (addRep (here b) (here c))) a.den (Nat.pos_of_ne_zero a.den_nz)
 have r := addRep (mulRep (here a) (here b)) (mulRep (here a) (here c))
 conv at l => arg 2; simp only [castProd,idis,idisR,it,im,isw]
 conv at r => arg 2; simp only [castProd,idis,idisR,it,im,isw]
 conv at l => arg 3; simp only [mulAssoc,Nat.mul_comm,nl]
 conv at r => arg 3; simp only [mulAssoc,Nat.mul_comm,nl]
 exact eqRep l r
private theorem dm (a b c : Rat) : (a+b)*c = a*c+b*c := by
 rw [mc,md,mc c a,mc c b]

def basisProduct (t : Rat) (x y : Rat × Rat) : Rat × Rat :=
  (x.1*y.1 + t*(x.2*y.2), x.1*y.2 + x.2*y.1)

private theorem swapFactors (a b c : Rat) : a*(b*c) = b*(a*c) := by
  rw [← ma, mc a b, ma]

theorem basisAssociative (t : Rat) (x y z : Rat × Rat) :
    basisProduct t (basisProduct t x y) z = basisProduct t x (basisProduct t y z) := by
  apply Prod.ext <;> (conv => congr <;> simp only [basisProduct, dm, md, ma, mc, swapFactors, aa, ac, al])

theorem basisReduction :
    basisProduct 2 (0,1) (0,1) = (2,0) ∧
    basisProduct 2 (1,1) (1,1) = (3,2) := by decide +kernel
end SFT.MathematicsTranslation.Alext
