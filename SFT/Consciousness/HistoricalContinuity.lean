import SFT.Historical.HostIdentity

/-!
Maria Smith, NEW-1, RED-5 and cross-host reincarnation.

The historical consciousness indestructibility claim tracks the odd denominator
after the host factors clear. A shared recurrent orbit allows a phase offset.
The later IdentityContinuity entry additionally asks for lawful lineage and
a retained subject invariant. The last theorem makes the missing premise explicit.
None of these mathematical tests measures subjective experience.
-/
namespace SFT.Consciousness.HistoricalContinuity
open HistoricalFidelity SFT.Foundation.ExactPartCarrier
local notation "R(" a "," b ")" => state a b (by decide) (by decide)

def commonFuture (x y : Part) := ∃ i j, walk i x = walk j y
def sharedTail (x y : Part) := ∃ i j, ∀ t, walk (i+t) x = walk (j+t) y

theorem persists : commonFuture x y ↔ sharedTail x y := by
 constructor
 · rintro ⟨i,j,h⟩
   refine ⟨i,j,fun t => ?_⟩
   rw [composeWalk,composeWalk,h]
 · rintro ⟨i,j,h⟩
   exact ⟨i,j,h 0⟩

theorem afterHost (a b : Nat) :
 commonFuture x y ↔ commonFuture (walk a x) (walk b y) := by
 constructor
 · intro h
   obtain ⟨i,j,t⟩ := persists.mp h
   refine ⟨i+b,j+a,?_⟩
   rw [← composeWalk,← composeWalk,Nat.add_left_comm a i b,Nat.add_left_comm b j a,Nat.add_comm b a]
   exact t (a+b)
 · rintro ⟨i,j,h⟩
   exact ⟨a+i,b+j,(composeWalk x a i).trans (h.trans (composeWalk y b j).symm)⟩

theorem representative (positive : 0<n) (period : walk n x=x) (t : Nat) :
 ∃ i, i<n ∧ walk t x=walk i x := by
 induction t with
 | zero => exact ⟨0,positive,rfl⟩
 | succ t ih =>
   obtain ⟨i,lt,h⟩ := ih
   have next : walk (t+1) x=walk (i+1) x := congrArg SFT.Foundation.ExactOperations.foldPart h
   cases Nat.lt_or_eq_of_le (show i+1≤n from lt) with
   | inl smaller => exact ⟨i+1,smaller,next⟩
   | inr last => rw [last] at next; exact ⟨0,positive,next.trans period⟩

/-- Even if two hosts meet before clearing, the meeting can be witnessed
    in the first complete period of each cleared host. -/
theorem finiteCrossHostTest (a b : Nat) (p : 0<m) (q : 0<n)
 (u : walk m (walk a x)=walk a x) (v : walk n (walk b y)=walk b y) :
 sharedTail x y ↔ ∃ i j, i<m ∧ j<n ∧ walk (a+i) x=walk (b+j) y := by
 constructor
 · intro h
   obtain ⟨r,s,e⟩ := (afterHost a b).mp (persists.mpr h)
   obtain ⟨i,hi,f⟩ := representative p u r
   obtain ⟨j,hj,g⟩ := representative q v s
   exact ⟨i,j,hi,hj,(composeWalk x a i).trans
     (f.symm.trans (e.trans (g.trans (composeWalk y b j).symm)))⟩
 · rintro ⟨i,j,_,_,e⟩
   exact persists.mp ⟨a+i,b+j,e⟩

theorem reincarnationExample : sharedTail R(3,20) R(7,40) :=
 persists.mp ⟨4,3,rfl⟩

theorem sameOddCoreInsufficient :
 (R(1,7)).denominator=(R(3,7)).denominator ∧ ¬ sharedTail R(1,7) R(3,7) := by
 refine ⟨rfl,fun h => ?_⟩
 obtain ⟨i,j,e⟩ := persists.mpr h
 exact disjoint i j e

theorem indestructibility (p d a k : Nat) (hp : 0<p) (hd : 1<d) (odd : d%2=1)
 (bound : p≤2^a*d) (reduced : Nat.gcd p (2^a*d)=1) :
 (walk k (state p (2^a*d) hp bound)).denominator ≠ 1 := by
 intro h
 have e := ((reachesOneExactly p d a k hp (Nat.lt_trans (by decide) hd) odd bound reduced).mp h).1
 rw [e] at hd
 exact Nat.lt_irrefl _ hd

def laterCriterion (lineage retained : Prop) := lineage ∧ retained

theorem orbitDoesNotSupplyLineage :
 ∃ x y, sharedTail x y ∧ ¬ laterCriterion False (sharedTail x y) :=
 ⟨_,_,reincarnationExample,fun h => h.1⟩
end SFT.Consciousness.HistoricalContinuity
