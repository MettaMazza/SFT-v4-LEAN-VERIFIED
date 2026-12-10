import SFT.Historical.Retrieval
import SFT.Historical.HostIdentity

namespace HistoricalLoop
open HistoricalRetrieval HistoricalFidelity SFT.Foundation.ExactOperations

/-- The archived controller overwrites its single bit before each reversal.
    The output includes the forward rank, stored bit and recovered rank. -/
def cycleStep (q p : Nat) : Nat × Nat × Nat :=
  let y := next q ⟨p,0,1⟩
  (y.p,y.m,(previous q y).p)

def trace (q : Nat) : Nat → Nat → List (Nat × Nat × Nat)
  | 0,_ => []
  | n+1,p => let t := cycleStep q p
             t :: trace q n t.2.2

theorem controlled (q p : Nat) (inside : p<q) : (cycleStep q p).2.2=p :=
  congrArg Frame.p (recover q p 0 1 inside (by decide))

theorem repeatControlled (q p n : Nat) (inside : p<q) :
    trace q n p = List.replicate n (cycleStep q p) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [trace,controlled q p inside,ih,List.replicate_succ]

theorem original : trace 4 3 1 = [(2,0,1),(2,0,1),(2,0,1)] := rfl
theorem boundary : cycleStep 4 4 = (4,1,2) ∧ cycleStep 4 2 = (4,1,2) := ⟨rfl,rfl⟩
theorem autonomous : walk 2 (normalizePart 1 4 (by decide) (by decide))=one := rfl
end HistoricalLoop
