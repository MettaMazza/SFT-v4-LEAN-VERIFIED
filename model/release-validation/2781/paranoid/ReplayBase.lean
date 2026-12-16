-- Explicit dependencies for string literals. Lean4lean orders roots by Name.quickCmp.
def ReplayPrimitives1292505 (n : Nat) : String := String.ofList [Char.ofNat n]
#print axioms ReplayPrimitives1292505
