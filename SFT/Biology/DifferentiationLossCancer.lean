import SFT.Host.Canonical
namespace SFT.Biology.DifferentiationLossCancer
open SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
inductive State where
 | progenitor | differentiated | cyclingA | cyclingB
 deriving BEq

def stateName : State → String
 | .progenitor => "progenitor"
 | .differentiated => "differentiated"
 | .cyclingA => "cycling-a"
 | .cyclingB => "cycling-b"
def normalEdges : List (State × State) := [(.progenitor,.differentiated)]
def malignantEdges : List (State × State) := [(.cyclingA,.cyclingB),(.cyclingB,.cyclingA)]
def normalStep : State → Option State
 | .progenitor => some .differentiated
 | .differentiated => none
 | .cyclingA => none
 | .cyclingB => none
def malignantStep : State → Option State
 | .progenitor => none
 | .differentiated => none
 | .cyclingA => some .cyclingB
 | .cyclingB => some .cyclingA
def advance : Nat → State → Option State
 | 0,s => some s
 | n+1,s => match malignantStep s with
   | none => none
   | some next => advance n next
def missingDifferentiation : Bool := !(malignantEdges.any (fun e => e.2 == .differentiated))
def cyclePresent : Bool := malignantStep .cyclingA == some .cyclingB && malignantStep .cyclingB == some .cyclingA
def mechanism (cycle differentiationLoss controlEscape : Bool) : Bool := cycle && differentiationLoss && controlEscape
def edgeValue (e : State × State) : Canonical.Value := .array [.text (stateName e.1),.text (stateName e.2)]
def record : Canonical.Value := .object [
 ("normal_edges",.array (normalEdges.map edgeValue)),("normal_terminal",.text (stateName .differentiated)),
 ("malignant_edges",.array (malignantEdges.map edgeValue)),("persistent_nonterminal_cycle",.boolean cyclePresent),
 ("required_differentiation_transition",.text "structurally-absent"),
 ("division_death_differentiation_control_escape",.boolean true),
 ("cycling_alone_sufficient",.boolean (mechanism true false false))]

theorem normalTerminates : normalStep .progenitor=some .differentiated ∧ normalStep .differentiated=none := ⟨rfl,rfl⟩
theorem completeNormalIncidence (s t : State) : (s,t) ∈ normalEdges ↔ normalStep s=some t := by
 constructor
 · intro h
   cases h with
   | head => rfl
   | tail _ h => cases h
 · intro h
   cases s <;> cases t <;> cases h
   exact List.Mem.head _
theorem completeMalignantIncidence (s t : State) : (s,t) ∈ malignantEdges ↔ malignantStep s=some t := by
 constructor
 · intro h
   cases h with
   | head => rfl
   | tail _ h =>
     cases h with
     | head => rfl
     | tail _ h => cases h
 · intro h
   cases s <;> cases t <;> cases h
   · exact List.Mem.head _
   · exact List.Mem.tail _ (List.Mem.head _)
theorem closedCycle (n : Nat) :
 (advance n .cyclingA=some .cyclingA ∨ advance n .cyclingA=some .cyclingB) ∧
 (advance n .cyclingB=some .cyclingA ∨ advance n .cyclingB=some .cyclingB) := by
 induction n with
 | zero => exact ⟨Or.inl rfl,Or.inr rfl⟩
 | succ n ih => exact ⟨ih.2,ih.1⟩
theorem neverDifferentiates (n : Nat) : advance n .cyclingA≠some .differentiated := by
 intro h
 cases (closedCycle n).1 with
 | inl a => cases a.symm.trans h
 | inr b => cases b.symm.trans h
theorem persistentTwoCycle (n : Nat) : advance (n+2) .cyclingA=advance n .cyclingA := rfl
theorem differentiationMissing : missingDifferentiation=true := rfl
theorem allThreeNecessary (a b c : Bool) : mechanism a b c=true ↔ a=true ∧ b=true ∧ c=true := by
 cases a <;> cases b <;> cases c <;> decide
theorem cyclingAloneRejected : mechanism true false false=false := rfl
theorem missingLossRejected (c : Bool) : mechanism true false c=false := by cases c <;> rfl
theorem missingEscapeRejected (b : Bool) : mechanism true b false=false := by cases b <;> rfl
theorem malignantWitnessAccepted : mechanism cyclePresent missingDifferentiation true=true := rfl
end SFT.Biology.DifferentiationLossCancer
