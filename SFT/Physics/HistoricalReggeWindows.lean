import SFT.Historical.PhysicsReturn

namespace HistoricalReggeWindows

-- Energies are hundredths of MeV. Their squares are units of 10^(-10) GeV².
-- n = J - 1, so n = 0 is the first observation in both formulae.
def earlier (n : Nat) := (59 + 110*n) * 100000000
def later (n : Nat) := (60 + 120*n) * 100000000
def blend (a b n : Nat) := a * earlier n + b * later n

abbrev Window (lo hi den value : Nat) : Prop :=
  den * (lo * lo) ≤ value ∧ value ≤ den * (hi * hi)

abbrev AllFive (den : Nat) (f : Nat → Nat) : Prop :=
  Window 70219 84833 den (f 0) ∧
  Window 126780 136860 den (f 1) ∧
  Window 161540 176220 den (f 2) ∧
  Window 183000 210400 den (f 3) ∧
  Window 221500 244500 den (f 4)

theorem bothLines : AllFive 1 earlier ∧ AllFive 1 later := by decide

private theorem distributeProduct (a b c : Nat) : (a+b)*c=a*c+b*c := by
 rw [Nat.mul_comm (a+b),Nat.mul_add,Nat.mul_comm c a,Nat.mul_comm c b]

theorem weightedWindow {lo hi x y : Nat} (a b : Nat)
    (hx : Window lo hi 1 x) (hy : Window lo hi 1 y) :
    Window lo hi (a+b) (a*x+b*y) := by
  unfold Window at hx hy
  rw [Nat.one_mul, Nat.one_mul] at hx hy
  unfold Window
  rw [distributeProduct, distributeProduct]
  exact ⟨Nat.add_le_add (Nat.mul_le_mul_left a hx.1) (Nat.mul_le_mul_left b hy.1),
         Nat.add_le_add (Nat.mul_le_mul_left a hx.2) (Nat.mul_le_mul_left b hy.2)⟩

-- Divide by a+b for every nonzero pair. No mass or width is refitted.
theorem everyRationalBlend (a b : Nat) : AllFive (a+b) (blend a b) := by
  obtain ⟨⟨p,q,r,s,t⟩,⟨u,v,w,x,y⟩⟩ := bothLines
  exact ⟨weightedWindow a b p u, weightedWindow a b q v,
         weightedWindow a b r w, weightedWindow a b s x, weightedWindow a b t y⟩

-- A line on equally spaced spins obeys q1+q3 = q2+q2.
-- Even the largest possible outer sum falls below the smallest middle sum.
theorem centreGap :
    77549*77549 + 169090*169090 + 116119699 = 131760*131760 + 131760*131760 := by decide

theorem centresExcludeEqualSteps (den x y z : Nat) (positive : 0 < den)
    (firstUpper : x ≤ den * (77549*77549))
    (secondLower : den * (131760*131760) ≤ y)
    (thirdUpper : z ≤ den * (169090*169090)) :
    x + z < y + y := by
  have gap : 77549*77549 + 169090*169090 < 131760*131760 + 131760*131760 := by decide
  have scaled := Nat.mul_lt_mul_of_pos_left gap positive
  rw [Nat.mul_add, Nat.mul_add] at scaled
  exact Nat.lt_of_le_of_lt (Nat.add_le_add firstUpper thirdUpper)
    (Nat.lt_of_lt_of_le scaled (Nat.add_le_add secondLower secondLower))

def massWindows : List (Nat × Nat) :=
  [(77503,77549),(131760,131880),(168670,169090),(195100,198300),(229500,236500)]

def centreHits (f : Nat → Nat) : List Bool :=
  massWindows.zipIdx.map fun ((lo,hi),n) => decide (Window lo hi 1 (f n))

theorem differentCentreHits :
    centreHits earlier = [false,false,false,true,false] ∧
    centreHits later = [false,false,false,false,true] := by decide

def aligned (n : Nat) : Bool :=
  decide (HistoricalLoop.eqQ (earlier n,10000000000) (HistoricalPhysics.anchored (n+1))) &&
  decide (HistoricalLoop.eqQ (later n,10000000000) (HistoricalPhysics.terminal (n+1)))

theorem sameFivePredictions : (List.range 5).all aligned = true := by decide
end HistoricalReggeWindows
