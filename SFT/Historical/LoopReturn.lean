namespace HistoricalLoop
-- Positive denominators are maintained by construction from one and
-- positive integer factors. Compare the unreduced fractions exactly.
abbrev Q := Nat × Nat
def add (a b : Q) : Q := (a.1*b.2+b.1*a.2,a.2*b.2)
def eqQ (a b : Q) := a.2>0 ∧ b.2>0 ∧ a.1*b.2=b.1*a.2
def ltQ (a b : Q) := a.2>0 ∧ b.2>0 ∧ a.1*b.2<b.1*a.2
instance (a b : Q) : Decidable (eqQ a b) := by unfold eqQ; infer_instance
instance (a b : Q) : Decidable (ltQ a b) := by unfold ltQ; infer_instance
def positive (q : Q) : Option Q := if q.1>0 ∧ q.2>0 then some q else none
def foldLow (q : Q) := add q q
theorem floorRoutes :
 positive (0,1) = none ∧ positive (1,4) = some (1,4) ∧
 eqQ (foldLow (1,4)) (1,2) ∧ eqQ (foldLow (foldLow (1,4))) (1,1) ∧
 eqQ (add (1,4) (1,4)) (1,2) := by decide

def squares : Nat → Q
 | 0 => (0,1)
 | n+1 => add (squares n) (1,(n+1)^2)
def dyadic : Nat → Q
 | 0 => (0,1)
 | n+1 => add (dyadic n) (1,2^(n+1))

set_option maxRecDepth 8000
theorem originalTest : ltQ (1,1) (squares 20) ∧ ltQ (squares 20) (2,1) ∧
 eqQ (squares 21) (add (squares 20) (1,441)) ∧
 ltQ (squares 20) (squares 21) ∧ ltQ (squares 21) (2,1) := by decide
theorem differentExamples : eqQ (squares 1) (1,1) ∧ eqQ (dyadic 1) (1,2) ∧
 ltQ (dyadic 20) (1,1) ∧ ltQ (1,1) (squares 20) := by decide
end HistoricalLoop
