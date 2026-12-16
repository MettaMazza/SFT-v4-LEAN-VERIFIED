import Lean
#print Nat.instOrOp
#print Nat.lor
example : Nat.instOrOp = (⟨Nat.bitwise Bool.or⟩ : OrOp Nat) := rfl
