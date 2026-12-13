import SFT.Host.RationalArithmetic
import SFT.Host.IntegerEquality
import SFT.Materials.CrystallographyLaws
open scoped SFT.Host.RationalArithmetic SFT.Host.IntegerEquality
namespace SFT.Materials.PairDistanceLaw

def insertPosition (x : Int) : List Int → List Int
 | [] => [x]
 | y :: ys => if x ≤ y then x :: y :: ys else y :: insertPosition x ys

def sortedPositions (xs : List Int) := xs.foldr insertPosition []

def separations : List Int → List Int
 | [] => []
 | x :: xs => xs.map (fun y => y-x) ++ separations xs

def histogram (ds : List Int) : List (Int × Rat) :=
 (sortedPositions ds.eraseDups).map fun x => (x,(ds.count x : Rat) / (ds.length : Rat))

def pairDistribution (xs : List Int) : Except String (List (Int × Rat)) := do
 if xs.length < 2 then throw "pair distribution requires distinct positive positions"
 let _ ← xs.mapM (fun x => CrystallographyLaws.positive x "position")
 if xs.eraseDups.length != xs.length then throw "pair distribution requires distinct positive positions"
 pure (histogram (separations (sortedPositions xs)))

def shift (t : Int) (x : Int) := x+t

theorem insertShift (t x : Int) (xs : List Int) :
    insertPosition (shift t x) (xs.map (shift t)) = (insertPosition x xs).map (shift t) := by
 induction xs with
 | nil => rfl
 | cons y ys ih =>
  simp only [List.map_cons,insertPosition]
  by_cases h : x ≤ y
  · have ht : shift t x ≤ shift t y := (SFT.Host.IntegerEquality.shiftLe x y t).mpr h
    rw [ite_eq_left ht,ite_eq_left h]; rfl
  · have ht : ¬shift t x ≤ shift t y := fun he => h ((SFT.Host.IntegerEquality.shiftLe x y t).mp he)
    rw [ite_eq_right ht,ite_eq_right h,ih]; rfl

theorem sortedShift (t : Int) (xs : List Int) :
    sortedPositions (xs.map (shift t)) = (sortedPositions xs).map (shift t) := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
  change insertPosition (shift t x) (sortedPositions (xs.map (shift t))) = _
  rw [ih,insertShift]; rfl

theorem separationsShift (t : Int) (xs : List Int) :
    separations (xs.map (shift t)) = separations xs := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
  have cancel (ys : List Int) :
      (ys.map (shift t)).map (fun y => y - shift t x) = ys.map (fun y => y-x) := by
   induction ys with
   | nil => rfl
   | cons y ys h =>
    have eq : shift t y - shift t x = y-x := SFT.Host.IntegerEquality.shiftCancel y t x
    exact (congrArg (fun z => z :: _) eq).trans (congrArg (_ :: ·) h)
  change ((xs.map (shift t)).map (fun y => y-shift t x)) ++ separations (xs.map (shift t)) = _
  rw [cancel,ih]
  rfl

theorem translatedHistogram (t : Int) (xs : List Int) :
    histogram (separations (sortedPositions (xs.map (shift t)))) =
    histogram (separations (sortedPositions xs)) := by
 rw [sortedShift,separationsShift]

private theorem mapLength (f : α → β) (xs : List α) : (xs.map f).length = xs.length := by
 induction xs with
 | nil => rfl
 | cons _ _ ih => exact congrArg Nat.succ ih
private theorem appendLength (xs ys : List α) : (xs ++ ys).length = xs.length + ys.length := by
 induction xs with
 | nil => exact (Nat.zero_add _).symm
 | cons _ _ ih => exact (congrArg Nat.succ ih).trans (Nat.succ_add _ _).symm
theorem pairCount (xs : List Int) :
    2 * (separations xs).length = xs.length * (xs.length - 1) := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
   rw [separations,appendLength,mapLength,Nat.mul_add,ih,List.length_cons]
   cases h : xs.length with
   | zero => rfl
   | succ n =>
     change 2*(n+1)+(n+1)*n = ((n+1)+1)*(n+1)
     rw [Nat.two_mul,Nat.succ_mul (n+1),Nat.mul_succ]
     exact (Nat.add_comm ((n+1)+(n+1)) ((n+1)*n)).trans (Nat.add_assoc _ _ _).symm
end SFT.Materials.PairDistanceLaw
