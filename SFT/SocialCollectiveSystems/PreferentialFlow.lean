import SFT.Mathematics.FiniteDifferenceBounds
import SFT.Host.Canonical
namespace SFT.SocialCollectiveSystems.PreferentialFlow
open SFT.Foundation.FractionReduction SFT.Foundation.ExactOperations
open SFT.Mathematics.ExactRatioRelations SFT.Mathematics.FiniteDifferenceBounds SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def capacity (k : Nat) : Nat := 2^(k+1)
theorem capacityAtLeastTwo (k : Nat) : 2≤capacity k :=
 Nat.le_trans (Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le k))) (dyadicExceedsIndex (k+1))
theorem retainedPositive (k : Nat) : 0<capacity k-1 :=
 SFT.Foundation.ExactCast.subtractPositive _ _ (capacityAtLeastTwo k)
def routed (k : Nat) : PositiveFraction := ratio 1 (capacity k) (by decide) (Nat.pow_pos (by decide))
def retained (k : Nat) : PositiveFraction := ratio (capacity k-1) (capacity k) (retainedPositive k) (Nat.pow_pos (by decide))
theorem routedReduced (k : Nat) : Nat.gcd 1 (capacity k)=1 := by
 have h := (gcdDivides 1 (capacity k)).1
 have upper : Nat.gcd 1 (capacity k)≤1 := by
  obtain ⟨t,ht⟩ := h
  cases t with
  | zero => exact Nat.noConfusion (ht.trans (Nat.mul_zero _))
  | succ t =>
   calc
    _ ≤ Nat.gcd 1 (capacity k)*t+Nat.gcd 1 (capacity k) := Nat.le_add_left _ _
    _ = Nat.gcd 1 (capacity k)*(t+1) := (Nat.mul_succ _ _).symm
    _ = 1 := ht.symm
 exact Nat.le_antisymm upper (gcdPositive _ _ (Nat.pow_pos (by decide)))
theorem retainedReduced (k : Nat) : Nat.gcd (capacity k-1) (capacity k)=1 := by
 have hd := gcdDivides (capacity k-1) (capacity k)
 have h := dividesSubtract hd.2 hd.1
 have e : capacity k-(capacity k-1)=1 := by
  have q := subtractAdd (capacity k) 1 (Nat.le_trans (by decide : 1≤2) (capacityAtLeastTwo k))
  calc
   capacity k-(capacity k-1) = ((capacity k-1)+1)-(capacity k-1) := congrArg (fun x => x-(capacity k-1)) q.symm
   _ = (1+(capacity k-1))-(capacity k-1) := congrArg (fun x => x-(capacity k-1)) (Nat.add_comm _ _)
   _ = 1 := SFT.Foundation.ExactCast.addSubtract _ _
 rw [e] at h
 have upper : Nat.gcd (capacity k-1) (capacity k)≤1 := by
  obtain ⟨t,ht⟩ := h
  cases t with
  | zero => exact Nat.noConfusion (ht.trans (Nat.mul_zero _))
  | succ t =>
   calc
    _ ≤ Nat.gcd (capacity k-1) (capacity k)*t+Nat.gcd (capacity k-1) (capacity k) := Nat.le_add_left _ _
    _ = Nat.gcd (capacity k-1) (capacity k)*(t+1) := (Nat.mul_succ _ _).symm
    _ = 1 := ht.symm
 exact Nat.le_antisymm upper (gcdPositive _ _ (Nat.pow_pos (by decide)))
theorem routedCounts (k : Nat) : (routed k).numerator=1 ∧ (routed k).denominator=capacity k := by
 constructor
 · change 1/Nat.gcd 1 (capacity k)=1
   rw [routedReduced,divisionOne]
 · change capacity k/Nat.gcd 1 (capacity k)=capacity k
   rw [routedReduced,divisionOne]
theorem retainedCounts (k : Nat) : (retained k).numerator=capacity k-1 ∧ (retained k).denominator=capacity k := by
 constructor
 · change (capacity k-1)/Nat.gcd (capacity k-1) (capacity k)=capacity k-1
   rw [retainedReduced,divisionOne]
 · change capacity k/Nat.gcd (capacity k-1) (capacity k)=capacity k
   rw [retainedReduced,divisionOne]
theorem completeOne (k : Nat) : (routed k).numerator+(retained k).numerator=capacity k := by
 rw [(routedCounts k).1,(retainedCounts k).1,Nat.add_comm]
 exact subtractAdd _ _ (Nat.le_trans (by decide : 1≤2) (capacityAtLeastTwo k))
theorem capacityDoubles (k : Nat) : capacity (k+1)=capacity k+capacity k := dyadicDenominatorStep (k+1)
theorem strictRetained (k : Nat) :
 (retained k).numerator*(retained (k+1)).denominator < (retained (k+1)).numerator*(retained k).denominator := by
 rw [(retainedCounts k).1,(retainedCounts (k+1)).1,(retainedCounts k).2,(retainedCounts (k+1)).2,capacityDoubles]
 let d := capacity k
 have hd : 0<d := Nat.pow_pos (by decide)
 have h1 : d-1+1=d := subtractAdd _ _ (Nat.le_trans (by decide : 1≤2) (capacityAtLeastTwo k))
 have h2 : d+d-1=(d-1)+d := by
  calc
   d+d-1 = ((d-1)+1)+d-1 := congrArg (fun x => x+d-1) h1.symm
   _ = ((d-1)+d)+1-1 := by rw [Nat.add_assoc (d-1) 1 d,Nat.add_comm 1 d,← Nat.add_assoc]
   _ = (d-1)+d := SFT.Foundation.ExactCast.addSubtract _ _
 have e : ((d-1)+d)*d=(d-1)*(d+d)+d := by
  rw [addMul,Nat.mul_add]
  have q : d*d=(d-1)*d+d := by
   conv => lhs; lhs; rw [← h1]
   rw [addMul,Nat.one_mul]
  rw [q,Nat.add_assoc]
 rw [h2,e]
 exact Nat.lt_add_of_pos_right hd
def conservationCheck (k : Nat) : Bool :=
 (routed k).numerator*(retained k).denominator+(retained k).numerator*(routed k).denominator == (routed k).denominator*(retained k).denominator
def orderCheck (k : Nat) : Bool := decide ((retained k).numerator*(retained (k+1)).denominator < (retained (k+1)).numerator*(retained k).denominator)
theorem conservationPassed (k : Nat) : conservationCheck k=true := by
 have h : (routed k).numerator*(retained k).denominator+(retained k).numerator*(routed k).denominator=(routed k).denominator*(retained k).denominator := by
  rw [(routedCounts k).2,(retainedCounts k).2,← addMul,completeOne]
 unfold conservationCheck
 rw [h]
 have reflBool (n : Nat) : (n==n)=true := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih
 exact reflBool _
theorem orderPassed (k : Nat) : orderCheck k=true := decide_eq_true (strictRetained k)
def fractionValue (q : PositiveFraction) : Canonical.Value := .object [("numerator",.integer (.ofNat q.numerator)),("denominator",.integer (.ofNat q.denominator))]
def rowValue (k : Nat) : Canonical.Value := .array [.integer (.ofNat (k+1)),fractionValue (routed k),fractionValue (retained k)]
def record (depth : Int := 7) : Canonical.Value := .object [
 ("rows",.array ((List.range depth.toNat).map rowValue)),
 ("conserved",.boolean ((List.range depth.toNat).all conservationCheck)),
 ("majority_strictly_rises",.boolean ((List.range (depth.toNat-1)).all orderCheck))]
theorem everyConservationCheck (ks : List Nat) : ks.all conservationCheck=true := by
 induction ks with
 | nil => rfl
 | cons k ks ih =>
  change conservationCheck k && ks.all conservationCheck=true
  rw [conservationPassed,ih]
  rfl
theorem everyOrderCheck (ks : List Nat) : ks.all orderCheck=true := by
 induction ks with
 | nil => rfl
 | cons k ks ih =>
  change orderCheck k && ks.all orderCheck=true
  rw [orderPassed,ih]
  rfl
theorem originalSevenRows : (List.range 7).map (fun k => (k+1,(routed k).denominator,(retained k).numerator))=[(1,2,1),(2,4,3),(3,8,7),(4,16,15),(5,32,31),(6,64,63),(7,128,127)] := rfl
end SFT.SocialCollectiveSystems.PreferentialFlow
