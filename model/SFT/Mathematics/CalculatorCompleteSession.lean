import SFT.Mathematics.CalculatorCompleteMachine
namespace SFT.Mathematics.CalculatorCompleteSession
open SFT.Mathematics SFT.Host CalculatorValues
set_option genInjectivity false in
structure HistoryEntry where
 index : Nat
 expression : String
 angleMode : String
 calculation : CalculatorMachine.Calculation

theorem HistoryEntry.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : HistoryEntry.mk x0 x1 x2 x3 = HistoryEntry.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem HistoryEntry.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : HistoryEntry.mk x0 x1 x2 x3 = HistoryEntry.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact HistoryEntry.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure Session where
 places : Int := 18
 angleMode : String := "rad"
 operationLimit : Int := 10000
 memory : Value := .scalar .emptyOne
 answer : Value := .scalar .emptyOne
 history : List HistoryEntry := []

theorem Session.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Session.mk x0 x1 x2 x3 x4 x5 = Session.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Session.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Session.mk x0 x1 x2 x3 x4 x5 = Session.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Session.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl

def create (places : Int := 18) (angleMode : String := "rad") (operationLimit : Int := 10000) : Except String Session :=
 if ["rad","deg","grad"].any (Text.equal angleMode) then .ok {places := places,angleMode := angleMode,operationLimit := operationLimit}
 else .error "angle mode must be rad, deg or grad"
def setAngleMode (session : Session) (mode : String) : Except String Session :=
 if ["rad","deg","grad"].any (Text.equal mode) then .ok {session with angleMode := mode}
 else .error "angle mode must be rad, deg or grad"
def evaluate (session : Session) (expression : String) : Except String (CalculatorMachine.Calculation × Session) := do
 let calculation ← CalculatorCompleteMachine.calculateWithSymbols expression session.places session.operationLimit session.angleMode [("ans",session.answer),("mem",session.memory)]
 let entry : HistoryEntry := ⟨session.history.length+1,expression,session.angleMode,calculation⟩
 pure (calculation,{session with answer := calculation.value,history := session.history ++ [entry]})
def memoryStore (session : Session) (value : Option Value := none) : Value × Session :=
 let selected := value.getD session.answer
 (selected,{session with memory := selected})
def memoryClear (session : Session) : Value × Session :=
 (.scalar .emptyOne,{session with memory := .scalar .emptyOne})
def memoryAdd (session : Session) (value : Option Value := none) : Except String (Value × Session) := do
 let selected ← CalculatorOperations.add session.memory (value.getD session.answer)
 pure (selected,{session with memory := selected})
def memorySubtract (session : Session) (value : Option Value := none) : Except String (Value × Session) := do
 let selected ← CalculatorOperations.subtract session.memory (value.getD session.answer)
 pure (selected,{session with memory := selected})
def clearHistory (session : Session) : Session := {session with history := []}
def allClear (session : Session) : Session := {session with answer := .scalar .emptyOne}
end SFT.Mathematics.CalculatorCompleteSession
