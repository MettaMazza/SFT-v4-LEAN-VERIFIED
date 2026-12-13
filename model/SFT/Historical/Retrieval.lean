import SFT.Biology.SomaticGermlineOrbit
namespace HistoricalRetrieval
-- Fixed state denominator q. Memory m/w starts at 0/1.
set_option genInjectivity false in
structure Frame where
 p : Nat
 m : Nat
 w : Nat

theorem Frame.mk.inj {x0 x1 x2 y0 y1 y2} (h : Frame.mk x0 x1 x2 = Frame.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Frame.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Frame.mk x0 x1 x2 = Frame.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Frame.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def next (q : Nat) (x : Frame) : Frame :=
 ⟨if q < x.p+x.p then x.p+x.p-q else x.p+x.p,
  if q ≤ x.p+x.p then x.m+x.w else x.m, x.w+x.w⟩
def previous (q : Nat) (y : Frame) : Frame :=
 let w := y.w/2
 if y.m < w then ⟨y.p/2,y.m,w⟩ else
 ⟨if y.p=q then q/2 else (y.p+q)/2,y.m-w,w⟩
def iterate (f : Frame → Frame) : Nat → Frame → Frame
| 0,x => x
| k+1,x => f (iterate f k x)
theorem collision : next 2 ⟨1,0,1⟩ = next 2 ⟨2,0,1⟩ := rfl
theorem wrongAtOne : previous 2 (next 2 ⟨2,0,1⟩) = ⟨1,0,1⟩ := rfl
theorem archivedExample :
 iterate (next 30) 12 ⟨17,0,1⟩ = ⟨2,2185,4096⟩ ∧
 (iterate (previous 30) 7 ⟨2,2185,4096⟩).p = 4 ∧
 iterate (previous 30) 12 ⟨2,2185,4096⟩ = ⟨17,0,1⟩ := by
 repeat' first | constructor | rfl
open SFT.Foundation.FractionReduction
theorem strip (m w : Nat) : m+w-w=m := by
 have e := addSubtractSame m 0 w
 rw [Nat.zero_add,Nat.sub_zero] at e
 exact e
theorem half (p : Nat) : (p+p)/2=p := by
 rw [← Nat.mul_two,Nat.mul_comm p 2,divisionMultiple 2 p (by decide : 0<2)]
theorem recover (q p m w : Nat) (inside : p<q) (memory : m<w) :
 previous q (next q ⟨p,m,w⟩) = ⟨p,m,w⟩ := by
 unfold previous next
 dsimp
 rw [half]
 cases Nat.lt_or_ge (p+p) q with
 | inl low =>
   rw [ite_eq_right (Nat.not_lt_of_ge (Nat.le_of_lt low)),
       ite_eq_right (Nat.not_le_of_gt low),ite_eq_left memory,half]
 | inr high =>
   rw [ite_eq_left high,ite_eq_right (Nat.not_lt_of_ge (Nat.le_add_left w m)),
       strip m w]
   cases Nat.lt_or_eq_of_le high with
   | inr eq =>
     rw [eq,ite_eq_right (Nat.lt_irrefl _),ite_eq_left rfl,half]
   | inl gt =>
     have back := subtractAdd _ _ high
     have neq : p+p-q ≠ q := by
       intro e
       rw [e] at back
       exact (Nat.ne_of_lt (Nat.add_lt_add inside inside)) back.symm
     rw [ite_eq_left gt,ite_eq_right neq,back,half]
theorem undo (q : Nat) (y : Frame) (inside : y.p<q) (memory : y.m<y.w) :
 previous q (next q y) = y := by
 cases y
 exact recover _ _ _ _ inside memory

theorem iterateShift (f : Frame → Frame) (n : Nat) (x : Frame) :
 iterate f (n+1) x = iterate f n (f x) := by
 induction n with
 | zero => rfl
 | succ n ih => rw [iterate,ih,iterate]

theorem retrieve (q : Nat) (x : Frame) (n : Nat)
 (valid : ∀ i, i<n → (iterate (next q) i x).p<q ∧
   (iterate (next q) i x).m < (iterate (next q) i x).w) :
 iterate (previous q) n (iterate (next q) n x) = x := by
 induction n with
 | zero => rfl
 | succ n ih =>
   have h := valid n (Nat.lt_succ_self n)
   rw [iterateShift]
   change iterate (previous q) n (previous q (next q (iterate (next q) n x))) = x
   rw [undo q _ h.1 h.2]
   exact ih (fun i hi => valid i (Nat.lt_succ_of_lt hi))
theorem threeRoundTrips :
 iterate (previous 5) 6 (iterate (next 5) 6 ⟨3,0,1⟩) = ⟨3,0,1⟩ ∧
 iterate (previous 7) 8 (iterate (next 7) 8 ⟨5,0,1⟩) = ⟨5,0,1⟩ ∧
 iterate (previous 15) 10 (iterate (next 15) 10 ⟨7,0,1⟩) = ⟨7,0,1⟩ := by
 repeat' first | constructor | rfl
end HistoricalRetrieval
