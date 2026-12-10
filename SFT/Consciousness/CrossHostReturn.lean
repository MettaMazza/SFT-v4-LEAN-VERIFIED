import SFT.Historical.Derivation
import SFT.Consciousness.HistoricalContinuity

namespace SFT.Consciousness.CrossHostReturn
open HistoricalFidelity HistoricalContinuity SFT.Foundation.ExactPartCarrier
open SFT.Foundation.ExactValueIdentity
local notation "R(" a "," b ")" => state a b (by decide) (by decide)
set_option maxRecDepth 20000
set_option maxHeartbeats 3000000

-- In V1 the set contains exactly the states at times 6 through 9.
def inWindow (x z : Part) := ∃ i, 6 ≤ i ∧ i < 10 ∧ walk i x = z
def windowMatch (x y : Part) := ∀ z, inWindow x z ↔ inWindow y z

theorem everyPositiveIsShared (h : windowMatch x y) : sharedTail x y := by
 obtain ⟨j,_,_,e⟩ := (h (walk 6 x)).mp ⟨6,Nat.le_refl _,by decide,rfl⟩
 exact persists.mp ⟨6,j,e.symm⟩

private theorem four (i : Nat) (a : 6 ≤ i) (b : i < 10) :
 i=6 ∨ i=7 ∨ i=8 ∨ i=9 := by
 rcases Nat.lt_or_eq_of_le (show i ≤ 9 from Nat.le_of_lt_succ b) with h|h
 · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ h) with g|g
   · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ g) with f|f
     · exact Or.inl (Nat.le_antisymm (Nat.le_of_lt_succ f) a)
     · exact Or.inr (Or.inl f)
   · exact Or.inr (Or.inr (Or.inl g))
 · exact Or.inr (Or.inr (Or.inr h))

theorem originalMatch : windowMatch R(3,20) R(7,40) := by
 intro z
 constructor
 · rintro ⟨i,a,b,rfl⟩
   rcases four i a b with rfl|rfl|rfl|rfl
   · exact ⟨9,by decide,by decide,rfl⟩
   · exact ⟨6,by decide,by decide,rfl⟩
   · exact ⟨7,by decide,by decide,rfl⟩
   · exact ⟨8,by decide,by decide,rfl⟩
 · rintro ⟨i,a,b,rfl⟩
   rcases four i a b with rfl|rfl|rfl|rfl
   · exact ⟨7,by decide,by decide,rfl⟩
   · exact ⟨8,by decide,by decide,rfl⟩
   · exact ⟨9,by decide,by decide,rfl⟩
   · exact ⟨6,by decide,by decide,rfl⟩

theorem missedByWindow : sharedTail R(1,11) R(2,11) ∧
    ¬ windowMatch R(1,11) R(2,11) := by
 refine ⟨persists.mp ⟨1,0,rfl⟩,fun h => ?_⟩
 obtain ⟨i,a,b,e⟩ := (h (walk 6 R(1,11))).mp ⟨6,Nat.le_refl _,by decide,rfl⟩
 have ne := congrArg Part.numerator e
 rcases four i a b with rfl|rfl|rfl|rfl
 · exact (by decide : (7 : Nat) ≠ 9) ne
 · exact (by decide : (3 : Nat) ≠ 9) ne
 · exact (by decide : (6 : Nat) ≠ 9) ne
 · exact (by decide : (1 : Nat) ≠ 9) ne

-- Search just one cleared orbit. The other host supplies a single target.
theorem onePeriod (a b : Nat) (hp : 0 < p) (hq : 0 < q)
 (u : walk p (walk a x) = walk a x) (v : walk q (walk b y) = walk b y) :
 sharedTail x y ↔ ∃ i, i < p ∧ walk i (walk a x) = walk b y := by
 constructor
 · intro h
   obtain ⟨i,j,_,lt,e⟩ := (finiteCrossHostTest a b hp hq u v).mp h
   rw [composeWalk x,composeWalk y] at e
   obtain ⟨r,hr,s⟩ := representative hp u (i+(q-j))
   refine ⟨r,hr,?_⟩
   rw [← s,composeWalk,e,← composeWalk,HistoricalFidelity.restore (Nat.le_of_lt lt),v]
 · rintro ⟨i,_,e⟩
   exact persists.mp ⟨a+i,b,(composeWalk x a i).trans e⟩

-- No period input is needed once both denominators are odd.
theorem boundedTest (a b : Nat) (h : (walk a x).denominator % 2 = 1)
 (g : (walk b y).denominator % 2 = 1) :
 sharedTail x y ↔ ∃ i, i < (walk a x).denominator ∧ walk i (walk a x) = walk b y := by
 obtain ⟨p,op,le,u⟩ := oddReturn _ h
 obtain ⟨q,oq,_,v⟩ := oddReturn _ g
 constructor
 · intro shared
   obtain ⟨i,lt,e⟩ := (onePeriod a b op.1 oq.1 u v).mp shared
   exact ⟨i,Nat.lt_of_lt_of_le lt le,e⟩
 · rintro ⟨i,_,e⟩
   exact persists.mp ⟨a+i,b,(composeWalk x a i).trans e⟩

-- The full named denominator-five family, including arbitrarily long transients.
private theorem small (n : Nat) (lo : 0<n) (hi : n≤5) :
 n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 := by
 rcases Nat.lt_or_eq_of_le hi with a|a
 · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ a) with b|b
   · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ b) with c|c
     · rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ c) with d|d
       · exact Or.inl (Nat.le_antisymm (Nat.le_of_lt_succ d) lo)
       · exact Or.inr (Or.inl d)
     · exact Or.inr (Or.inr (Or.inl c))
   · exact Or.inr (Or.inr (Or.inr (Or.inl b)))
 · exact Or.inr (Or.inr (Or.inr (Or.inr a)))

theorem fifth (x : Part) (d : x.denominator = 5) :
 ∃ i, i < 4 ∧ walk i x = R(1,5) := by
 have hi := x.throughOne
 rw [d] at hi
 rcases small _ x.positive hi with h|h|h|h|h
 · have e : x = R(1,5) := reducedValueIdentity _ _ (by rw [d,h] <;> rfl)
   exact ⟨0,by decide,e⟩
 · have e : x = R(2,5) := reducedValueIdentity _ _ (by rw [d,h] <;> rfl)
   rw [e]
   exact ⟨3,by decide,rfl⟩
 · have e : x = R(3,5) := reducedValueIdentity _ _ (by rw [d,h] <;> rfl)
   rw [e]
   exact ⟨1,by decide,rfl⟩
 · have e : x = R(4,5) := reducedValueIdentity _ _ (by rw [d,h] <;> rfl)
   rw [e]
   exact ⟨2,by decide,rfl⟩
 · have impossible := x.reduced
   rw [h,d] at impossible
   exact False.elim ((by decide : ¬ Nat.Coprime 5 5) impossible)

theorem clearedFive (p a : Nat) (hp : 0<p) (bound : p≤2^a*5)
 (red : Nat.gcd p (2^a*5)=1) :
 ∃ i, i<4 ∧ walk (a+i) (state p (2^a*5) hp bound) = R(1,5) := by
 have e := invariant p 5 a a hp (by decide) (by decide) bound red
 rw [Nat.sub_self,Nat.pow_zero,Nat.one_mul] at e
 obtain ⟨i,lt,h⟩ := fifth _ e
 exact ⟨i,lt,(composeWalk _ a i).trans h⟩

theorem allFiveHosts (p a q b : Nat) (hp : 0<p) (hq : 0<q)
 (u : p≤2^a*5) (v : q≤2^b*5)
 (r : Nat.gcd p (2^a*5)=1) (s : Nat.gcd q (2^b*5)=1) :
 sharedTail (state p (2^a*5) hp u) (state q (2^b*5) hq v) := by
 obtain ⟨i,_,f⟩ := clearedFive p a hp u r
 obtain ⟨j,_,g⟩ := clearedFive q b hq v s
 exact persists.mp ⟨a+i,b+j,f.trans g.symm⟩
theorem coreHypothesis :
 HistoricalDerivation.summary R(1,5) 4 = some (0,4,4) ∧
 HistoricalDerivation.verify 4 (.hypothesis R(1,5)) = some R(1,5) ∧
 ¬ HistoricalDerivation.Pure R(1,5) := by
 refine ⟨rfl,rfl,fun h => ?_⟩
 exact (by decide : (5 : Nat) ≠ 1) (congrArg Part.denominator (HistoricalDerivation.onlyOne h))
-- V2 C10s keeps a joint pattern and a common fixed point separately.
open SFT.Foundation.ExactOperations
theorem anchorAndThreshold :
 foldPart R(1,1) = R(1,1) ∧ takePart R(1,1) R(1,2) = .ok R(1,2) ∧
 strictlyLarger R(1,1) R(1,2) ∧
 (R(1,2)).numerator + (R(1,2)).numerator = (R(1,2)).denominator ∧
 foldPart R(1,3) = R(2,3) ∧ foldPart R(1,2) = R(1,1) := by
 refine ⟨rfl,rfl,?_,rfl,rfl,rfl⟩
 change 1*1 < 1*2
 decide

theorem jointPattern (t : Nat) :
 walk 2 R(1,5) = R(4,5) ∧
 walk (4+t) R(1,5) = walk t R(1,5) ∧
 walk (4+t) R(4,5) = walk t R(4,5) := by
 refine ⟨rfl,?_,?_⟩
 · exact (composeWalk _ 4 t).trans (congrArg (walk t) (show walk 4 R(1,5) = R(1,5) from rfl))
 · exact (composeWalk _ 4 t).trans (congrArg (walk t) (show walk 4 R(4,5) = R(4,5) from rfl))

-- V2 G9 uses the reduced numerator in its worked example. Keep that
-- reading separate from the rank on the full fifteen-position grid.
def originalRank (x : Part) := if x.denominator = 1 then 15 else x.numerator
def gridRank (x : Part) := x.numerator * (15 / x.denominator)
def residues (n : Nat) := (n%3,n%5)

theorem bridgeExample :
 foldPart R(2,15) = R(4,15) ∧
 residues (originalRank (foldPart R(2,15))) = residues (2+2) ∧
 residues (gridRank (foldPart R(2,15))) = residues (2+2) := ⟨rfl,rfl,rfl⟩

theorem bridgeReduction :
 foldPart R(3,15) = R(2,5) ∧
 residues (originalRank (foldPart R(3,15))) ≠ residues (3+3) ∧
 residues (gridRank (foldPart R(3,15))) = residues (3+3) := by
 refine ⟨rfl,?_,rfl⟩
 change ((2,2) : Nat × Nat) ≠ (0,1)
 decide

end SFT.Consciousness.CrossHostReturn
