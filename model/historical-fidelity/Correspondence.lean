import Phase
namespace HistoricalCorrespondence
open HistoricalPhase HistoricalFidelity SFT.Foundation SFT.Foundation.ExactOperations
open SFT.Foundation.ExactPartCarrier SFT.Foundation.FoldCastLaws
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

def triple (x : Part) := rotate (rotate x x) x
theorem tripling : triple R(1,9)=R(1,3) ∧ triple R(1,3)=one ∧
 triple R(2,3)=one ∧ triple one=one ∧ triple R(1,2)=R(1,2) := by
 repeat' first | constructor | rfl

theorem offsets : takePart R(2,3) R(1,2)=.ok R(1,6) ∧
 takePart R(1,2) R(1,3)=.ok R(1,6) ∧ rotate R(1,3) R(2,3)=one ∧
 rotate R(1,2) R(1,2)=one ∧ rotate R(1,3) R(1,3)=R(2,3) := by
 repeat' first | constructor | rfl

def scaledEqual (m : Nat) (a : Part) (n : Nat) (b : Part) :=
 m*a.numerator*b.denominator=n*b.numerator*a.denominator
theorem relations : scaledEqual 9 R(1,9) 2 R(1,2) ∧
 scaledEqual 4 R(1,2) 3 R(2,3) ∧ scaledEqual 10 R(1,20) 1 R(1,2) ∧
 unison R(1,2) R(1,2)=true := by repeat' first | constructor | rfl

theorem tuned :
 [1,2,3,4,5].map (fun n => phase (walk n R(1,3)) (walk n R(2,3))) =
 [.ok R(1,3),.ok R(2,3),.ok R(1,3),.ok R(2,3),.ok R(1,3)] ∧
 [1,2,3,4].map (fun n => returns R(1,3) n && returns R(2,3) n)=[false,true,false,true] ∧
 [1,2,3,4].map (fun n => returns R(1,3) n && returns R(1,5) n)=[false,false,false,true] ∧
 takePart one (foldPart R(2,3))=.ok R(2,3) := by repeat' first | constructor | rfl

theorem inertiaTrace : [0,1,2,3,4,5,6].map (fun n => walk n R(1,20)) =
 [R(1,20),R(1,10),R(1,5),R(2,5),R(4,5),R(3,5),R(1,5)] := rfl

-- The preimage difference in common denominator 2q is q/(2q).
theorem preimageGap (p q : Nat) : (p+q-p)*2 = 2*q := by
 have h := FractionReduction.addSubtractSame q 0 p
 rw [Nat.zero_add,Nat.sub_zero] at h
 rw [Nat.add_comm p q,h,Nat.mul_comm]

def dilute (x : Part) : Part :=
 normalizePart x.numerator (2*x.denominator) x.positive
 (Nat.le_trans x.throughOne (by rw [twoTimes]; exact Nat.le_add_right _ _))
theorem recoverOne (x : Part) : foldPart (dilute x)=x := by
 unfold dilute
 rw [foldNormalized]
 have e := ExactValueIdentity.normalizedRepresents _ _ x.positive x.throughOne x rfl
 refine Eq.trans ?_ e
 apply normalizationByFactors _ _ _ _ 2
 · rw [← twoTimes]
   exact ExactCast.castRetains _ _ (Nat.mul_pos (by decide) (denominatorPositive x))
     (Nat.mul_le_mul_left 2 x.throughOne)
 · rfl

def diluteN : Nat → Part → Part
 | 0,x => x
 | n+1,x => dilute (diluteN n x)
theorem restore (x : Part) (n : Nat) : walk n (diluteN n x)=x := by
 induction n with
 | zero => rfl
 | succ n ih =>
   have h := composeWalk (diluteN (n+1) x) 1 n
   rw [Nat.add_comm 1 n] at h
   rw [h,diluteN]
   change walk n (foldPart (dilute (diluteN n x)))=x
   rw [recoverOne,ih]

theorem dilutionTrace : diluteN 4 R(1,3)=R(1,48) ∧
 [0,1,2,3,4,5,6,7].map (fun n => walk n R(1,48)) =
 [R(1,48),R(1,24),R(1,12),R(1,6),R(1,3),R(2,3),R(1,3),R(2,3)] := ⟨rfl,rfl⟩

theorem conduit : foldPart R(3,5)=R(1,5) ∧ takePart R(1,2) R(1,5)=.ok R(3,10) ∧
 foldPart R(3,10)=R(3,5) ∧ foldPart R(1,4)=R(1,2) := by
 repeat' first | constructor | rfl

theorem sector : takePart one R(10,11)=.ok R(1,11) ∧ scaledEqual 11 R(1,11) 1 one ∧
 [0,1,2,3,4,5,6,7,8,9,10].map (fun n => walk n R(10,11)) =
 [R(10,11),R(9,11),R(7,11),R(3,11),R(6,11),R(1,11),R(2,11),R(4,11),R(8,11),R(5,11),R(10,11)] ∧
 [1,2,3,4,5,6,7,8,9,10].map (returns R(10,11)) =
 [false,false,false,false,false,false,false,false,false,true] := by repeat' first | constructor | rfl

theorem antipode (j : Nat) (h : j≤11) : j+(11-j)=11 :=
 (Nat.add_comm _ _).trans (FractionReduction.subtractAdd _ _ h)

#print axioms tripling
#print axioms offsets
#print axioms relations
#print axioms tuned
#print axioms inertiaTrace
#print axioms preimageGap
#print axioms restore
#print axioms dilutionTrace
#print axioms conduit
#print axioms sector
#print axioms antipode
end HistoricalCorrespondence
