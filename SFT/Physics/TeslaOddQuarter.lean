import SFT.Physics.TeslaBoundedCavity
import SFT.Physics.GeneratorOperations
namespace SFT.Physics.TeslaOddQuarter
open GeneratorOperations (CountInput)
def positiveCount : CountInput → Except String Nat
 | .boolean _=>.error "a generated count must be positive"
 | .integer (.negSucc _)=>.error "a generated count must be positive"
 | .integer (.ofNat 0)=>.error "a generated count must be positive"
 | .integer (.ofNat (n+1))=>.ok (n+1)
def predecessor : CountInput → Except String Nat
 | .boolean _=>.error "a generated count must be positive"
 | .integer (.negSucc _)=>.error "a generated count must be positive"
 | .integer (.ofNat 0)=>.error "a generated count must be positive"
 | .integer (.ofNat 1)=>.error "the One has no positive predecessor"
 | .integer (.ofNat (n+2))=>GeneratorOperations.positivePredecessor (.integer (.ofNat (n+2)))
def oddQuarterCount (input : CountInput) : Except String Nat := do
 let mode ← positiveCount input
 predecessor (.integer (.ofNat (mode+mode)))
def boundaryRoles (input : CountInput) : Except String (String×String×Nat) := do
 let quarters ← oddQuarterCount input
 let mode ← positiveCount input
 if quarters+1 == mode+mode then pure ("held-node","held-antinode",quarters)
 else throw "the odd-quarter successor did not close"
theorem predecessorBeyondOne (n : Nat) : predecessor (.integer (.ofNat (n+2)))=.ok (n+1) := rfl
theorem oneRejected : predecessor (.integer 1)=.error "the One has no positive predecessor" := rfl
theorem booleanRejected (b : Bool) : oddQuarterCount (.boolean b)=.error "a generated count must be positive" := rfl
theorem predecessorFirst (count candidate : Nat) (positive : 0<candidate) (step:candidate+1=count) :
 predecessor (.integer (.ofNat count))=.ok candidate ∧ ∀ earlier,earlier<candidate→earlier+1≠count := by
 have original := GeneratorOperations.firstPredecessorWitness count candidate positive step
 constructor
 · cases candidate with
   | zero=>cases positive
   | succ n=>cases step; rfl
 · exact original.2
theorem oddQuarterValue (n : Nat) : oddQuarterCount (.integer (.ofNat (n+1)))=.ok (n+n+1) := by
 change predecessor (.integer (.ofNat ((n+1)+(n+1))))=.ok (n+n+1)
 rw [Nat.succ_add]
 rfl
theorem successorClosure (n : Nat) : (n+n+1)+1=(n+1)+(n+1) :=
 (congrArg Nat.succ (Nat.succ_add n n)).symm
theorem originalBoundaryRoles (n : Nat) : boundaryRoles (.integer (.ofNat (n+1)))=
 .ok ("held-node","held-antinode",n+n+1) := by
 unfold boundaryRoles
 rw [oddQuarterValue]
 change (if (n+n+1)+1 == (n+1)+(n+1) then Except.ok ("held-node","held-antinode",n+n+1)
 else Except.error "the odd-quarter successor did not close") = _
 rw [successorClosure,SFT.Foundation.CommonRefinement.naturalEqualityReflexive]
 rfl
-- The source's two held endpoint roles alternate at each quarter act.
inductive Role where | node | antinode
def opposite : Role → Role | .node=>.antinode | .antinode=>.node
def roleAfter : Nat → Role | 0=>.node | n+1=>opposite (roleAfter n)
theorem oppositeTwice (role : Role) : opposite (opposite role)=role := by cases role <;> rfl
theorem evenRole (n : Nat) : roleAfter (2*n)=.node := by
 induction n with
 | zero=>rfl
 | succ n ih=>
  rw [Nat.mul_succ]
  change opposite (opposite (roleAfter (2*n)))=.node
  rw [oppositeTwice,ih]
theorem oddRole (n : Nat) : roleAfter (2*n+1)=.antinode := by
 change opposite (roleAfter (2*n))=.antinode
 rw [evenRole];rfl
theorem generatedOpposedRole (n : Nat) : roleAfter (n+n+1)=.antinode := by
 rw [←Nat.two_mul];exact oddRole n
theorem adjacentEvenExcluded (n : Nat) : roleAfter ((n+n+1)+1)≠Role.antinode := by
 rw [successorClosure,←Nat.two_mul,evenRole]
 intro h;cases h
theorem nextModeAddsTwo (n : Nat) : (n+1)+(n+1)+1=(n+n+1)+2 :=
 congrArg Nat.succ (successorClosure n).symm
theorem firstMode : oddQuarterCount (.integer 1)=.ok 1 := rfl
end SFT.Physics.TeslaOddQuarter
