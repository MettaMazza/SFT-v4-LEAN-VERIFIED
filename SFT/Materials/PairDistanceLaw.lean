import SFT.Materials.CrystallographyLaws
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
  · have ht : shift t x ≤ shift t y := by unfold shift; omega
    rw [if_pos ht,if_pos h]; rfl
  · have ht : ¬shift t x ≤ shift t y := by unfold shift; omega
    rw [if_neg ht,if_neg h,ih]; rfl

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
    have eq : shift t y - shift t x = y-x := by unfold shift; omega
    simp only [List.map_cons,eq,h]
  simp only [List.map_cons,separations,cancel,ih]

theorem translatedHistogram (t : Int) (xs : List Int) :
    histogram (separations (sortedPositions (xs.map (shift t)))) =
    histogram (separations (sortedPositions xs)) := by
 rw [sortedShift,separationsShift]

theorem pairCount (xs : List Int) :
    2 * (separations xs).length = xs.length * (xs.length - 1) := by
 induction xs with
 | nil => rfl
 | cons x xs ih =>
  simp only [separations,List.length_append,List.length_map,List.length_cons]
  cases h : xs.length with
  | zero => rw [h] at ih; omega
  | succ n =>
   rw [h] at ih
   simp only [Nat.succ_sub_one,Nat.succ_mul,Nat.mul_succ] at ih ⊢
   omega
end SFT.Materials.PairDistanceLaw
