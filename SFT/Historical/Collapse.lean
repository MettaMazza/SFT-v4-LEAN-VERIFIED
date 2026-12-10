import SFT.Foundation.FoldFibres
import SFT.Historical.HostIdentity
namespace HistoricalCollapse
open HistoricalFidelity SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open FoldFibres FoldDynamics FoldPhaseLaws
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

-- RED-3 assigns the midpoint to the lower branch. The separate transient
-- controller uses the upper branch there. Preserve both conventions.
def bit (x : Part) := decide (x.denominator < x.numerator+x.numerator)
def undo (y : Part) (b : Bool) := if b then (preimages y).2 else (preimages y).1

theorem inverse (x : Part) : undo (foldPart x) (bit x)=x := by
 unfold undo bit
 cases Nat.lt_or_ge x.denominator (x.numerator+x.numerator) with
 | inr h =>
   rw [ite_eq_right (fun e => Nat.not_lt_of_ge h (of_decide_eq_true e))]
   exact firstHalfRecovered x h
 | inl h =>
   rw [ite_eq_left (decide_eq_true h)]
   cases preimageExhaustion x (foldPart x) rfl with
   | inr e => exact e.symm
   | inl e =>
     have low := normalizedHalf (foldPart x).numerator
       ((foldPart x).denominator+(foldPart x).denominator) (foldPart x).positive
       (Nat.le_trans (foldPart x).throughOne (Nat.le_add_right _ _))
       (Nat.add_le_add (foldPart x).throughOne (foldPart x).throughOne)
     change (preimages (foldPart x)).1.numerator+(preimages (foldPart x)).1.numerator ≤
       (preimages (foldPart x)).1.denominator at low
     exact False.elim (Nat.not_lt_of_ge low (show (preimages (foldPart x)).1.denominator <
       (preimages (foldPart x)).1.numerator+(preimages (foldPart x)).1.numerator from
       (congrArg (fun z => z.denominator < z.numerator+z.numerator) e).mp h))

def bits : Nat → Part → List Bool
 | 0,_ => []
 | n+1,x => bit x :: bits n (foldPart x)
def rewind : List Bool → Part → Part
 | [],x => x
 | b::bs,x => undo (rewind bs x) b

theorem recovery (n : Nat) (x : Part) : rewind (bits n x) (walk n x)=x := by
 induction n generalizing x with
 | zero => rfl
 | succ n ih =>
   have e := composeWalk x 1 n
   rw [Nat.add_comm 1 n] at e
   rw [e,bits,rewind]
   change undo (rewind (bits n (foldPart x)) (walk n (foldPart x))) (bit x)=x
   rw [ih,inverse]

def tree : Nat → Part → List Part
 | 0,y => [y]
 | n+1,y => tree n (undo y false) ++ tree n (undo y true)

theorem appendSize (xs ys : List Part) : (xs++ys).length=xs.length+ys.length := by
 induction xs with
 | nil => exact (Nat.zero_add _).symm
 | cons x xs ih =>
   change (xs++ys).length+1=(xs.length+1)+ys.length
   rw [ih,Nat.succ_add]

theorem branchCount (n : Nat) (y : Part) : (tree n y).length=2^n := by
 induction n generalizing y with
 | zero => rfl
 | succ n ih => rw [tree,appendSize,ih,ih,Nat.pow_succ,Nat.mul_two]

theorem forwardUndo (x : Part) (b : Bool) : foldPart (undo x b)=x := by
 cases b
 · exact (bothGeneratedPreimagesValid x).1
 · exact (bothGeneratedPreimagesValid x).2

theorem storedUndo (x : Part) (b : Bool) : bit (undo x b)=b := by
 have h := inverse (undo x b)
 rw [forwardUndo] at h
 cases e : bit (undo x b) <;> rw [e] at h <;> cases b
 · rfl
 · exact False.elim (generatedPreimagesDistinct x h)
 · exact False.elim (generatedPreimagesDistinct x h.symm)
 · rfl

theorem everyHistory (bs : List Bool) (y : Part) :
 bits bs.length (rewind bs y)=bs ∧ walk bs.length (rewind bs y)=y := by
 induction bs with
 | nil => exact ⟨rfl,rfl⟩
 | cons b bs ih =>
   have e := composeWalk (undo (rewind bs y) b) 1 bs.length
   rw [Nat.add_comm 1 bs.length] at e
   change bits (bs.length+1) (undo (rewind bs y) b)=b::bs ∧
     walk (bs.length+1) (undo (rewind bs y) b)=y
   constructor
   · rw [bits,storedUndo,forwardUndo,ih.1]
   · rw [e]
     change walk bs.length (foldPart (undo (rewind bs y) b))=y
     rw [forwardUndo,ih.2]

theorem forwardTable :
 [R(3,8),R(1,3),R(1,2),R(7,8),R(1,5),one,R(2,3),R(5,16)].map foldPart =
 [R(3,4),R(2,3),one,R(3,4),R(2,5),one,R(1,3),R(5,8)] := rfl

theorem branchTable :
 tree 1 R(3,4)=[R(3,8),R(7,8)] ∧
 tree 2 R(3,4)=[R(3,16),R(11,16),R(7,16),R(15,16)] ∧
 tree 3 R(3,4)=[R(3,32),R(19,32),R(11,32),R(27,32),R(7,32),R(23,32),R(15,32),R(31,32)] :=
 ⟨rfl,rfl,rfl⟩

theorem memoryTable :
 [R(3,8),R(7,8),R(1,4),R(3,4),R(1,2),one,R(1,3),R(2,3),R(1,5),R(4,5)].map bit =
 [false,true,false,true,false,true,false,true,false,true] ∧
 bits 5 R(3,8)=[false,true,false,true,true] ∧ walk 5 R(3,8)=one ∧
 bits 4 R(7,16)=[false,true,true,false] ∧ walk 4 R(7,16)=one ∧
 bits 6 R(1,7)=[false,false,true,false,false,true] ∧ walk 6 R(1,7)=R(1,7) := by
 repeat' first | constructor | rfl
end HistoricalCollapse
