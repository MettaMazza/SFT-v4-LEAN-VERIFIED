import SFT.Biology.SomaticGermlineOrbit
namespace HistoricalCoupling
open SFT.Foundation SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier
open SFT.Foundation.FoldCastLaws SFT.Foundation.ExactCast SFT.Foundation.FractionReduction
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)
def half : Part := R(1,2)

theorem stabilize (x : Part) (guard : strictlyLarger x half) :
 ∃ y, takePart x half = .ok y ∧ foldPart y = foldPart x := by
 rw [takeAdmitted _ _ guard]
 refine ⟨_,rfl,?_⟩
 rw [foldNormalized,foldCountFormula]
 apply normalizationByFactors _ _ _ _ 2
 · have g : 1*x.denominator < x.numerator*2 := guard
   rw [Nat.one_mul,Nat.mul_two] at g
   have hd := denominatorPositive x
   change castNumerator ((x.numerator*2-1*x.denominator)+(x.numerator*2-1*x.denominator))
     (x.denominator*2) = _
   rw [Nat.one_mul,Nat.mul_two x.numerator,Nat.mul_comm x.denominator 2,
       ← twoTimes,castScale _ _ _ (by decide) hd,castRemoves _ _ hd g]
 · exact Nat.mul_comm _ _

def channel (a y b : Part) : Except String Part := do
 let signal ← takePart y a
 takePart b signal

theorem exampleBridge :
 takePart half R(3,8) = .ok R(1,8) ∧
 channel R(3,8) half R(4,5) = .ok R(27,40) := ⟨rfl,rfl⟩

-- Express the three rational inputs in a common positive denominator.
theorem undoTake (a b : Nat) (h : b≤a) : a-(a-b)=b := by
 have e := subtractAdd a b h
 have aux (u v : Nat) : u+v-v=u := by
   have t := addSubtractSame u 0 v
   rw [Nat.zero_add,Nat.sub_zero] at t
   exact t
 exact (congrArg (fun t => t-(a-b)) ((Nat.add_comm b (a-b)).trans e).symm).trans
   (aux b (a-b))

theorem decode (a y b : Nat) (ha : a<y) (hb : y-a<b) :
 y-(b-(b-(y-a)))=a := by
 rw [undoTake b _ (Nat.le_of_lt hb),undoTake y _ (Nat.le_of_lt ha)]

theorem injective (a c y b : Nat) (ha : a<y) (hb : y-a<b)
 (hc : c<y) (hd : y-c<b) (same : b-(y-a)=b-(y-c)) : a=c := by
 exact (decode a y b ha hb).symm.trans
   ((congrArg (fun r => y-(b-r)) same).trans (decode c y b hc hd))
#print axioms stabilize
#print axioms exampleBridge
#print axioms injective
theorem mediators :
 channel R(1,5) half R(4,5) = .ok R(1,2) ∧
 channel R(1,5) R(2,3) R(4,5) = .ok R(1,3) ∧
 channel R(1,5) R(3,4) R(4,5) = .ok R(1,4) ∧
 channel R(1,5) R(5,7) R(4,5) = .ok R(2,7) ∧
 channel R(1,5) R(7,8) R(4,5) = .ok R(1,8) := by
 repeat' first | constructor | rfl

theorem stabilizationExamples :
 takePart R(3,4) half = .ok R(1,4) ∧ foldPart R(3,4) = R(1,2) ∧
 takePart R(5,8) half = .ok R(1,8) ∧ foldPart R(5,8) = R(1,4) ∧
 takePart R(7,8) half = .ok R(3,8) ∧ foldPart R(7,8) = R(3,4) := by
 repeat' first | constructor | rfl

theorem bandwidth :
 channel R(1,3) half R(4,5) = .ok R(19,30) ∧
 channel R(1,5) half R(4,5) = .ok R(25,50) ∧
 channel R(2,5) half R(4,5) = .ok R(35,50) ∧
 channel R(1,7) half R(4,5) = .ok R(31,70) ∧
 channel R(2,7) half R(4,5) = .ok R(41,70) ∧
 channel R(3,7) half R(4,5) = .ok R(51,70) ∧
 channel R(1,8) half R(4,5) = .ok R(34,80) ∧
 channel R(2,8) half R(4,5) = .ok R(44,80) ∧
 channel R(3,8) half R(4,5) = .ok R(54,80) ∧
 channel R(1,16) half R(4,5) = .ok R(58,160) ∧
 channel R(2,16) half R(4,5) = .ok R(68,160) ∧
 channel R(3,16) half R(4,5) = .ok R(78,160) ∧
 channel R(4,16) half R(4,5) = .ok R(88,160) ∧
 channel R(5,16) half R(4,5) = .ok R(98,160) ∧
 channel R(6,16) half R(4,5) = .ok R(108,160) ∧
 channel R(7,16) half R(4,5) = .ok R(118,160) := by
 repeat' first | constructor | rfl
#print axioms mediators
#print axioms stabilizationExamples
#print axioms bandwidth
end HistoricalCoupling
