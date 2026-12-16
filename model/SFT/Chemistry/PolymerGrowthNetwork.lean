import SFT.Chemistry.PredictionApplicability
import SFT.Chemistry.MolecularGraphRefinement
import SFT.Mathematics.DiscreteObjects
namespace SFT.Chemistry.PolymerGrowthNetwork
open SFT.Host SFT.Mathematics.DiscreteObjects
abbrev Count := SFT.Physics.CapabilityValues.PositiveCount
set_option genInjectivity false in
structure Delta where
 label : String
 hand : String
 count : Count

theorem Delta.mk.inj {x0 x1 x2 y0 y1 y2} (h : Delta.mk x0 x1 x2 = Delta.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Delta.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Delta.mk x0 x1 x2 = Delta.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Delta.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

set_option genInjectivity false in
structure Transition where
 source : String
 destination : String
 operation : String
 carrierDelta : List Delta

theorem Transition.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Transition.mk x0 x1 x2 x3 = Transition.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Transition.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Transition.mk x0 x1 x2 x3 = Transition.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Transition.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

def makeTransition (source destination operation : String) (delta : List Delta := []) :
 Except String Transition :=
 if source.isEmpty || destination.isEmpty || operation.isEmpty then
 .error "polymer transition requires held source, destination and operation"
 else if delta.any (fun row=>!(has ["retained","joined","released","transferred"] row.hand)) then
 .error "polymer carrier change requires a held orientation"
 else .ok ⟨source,destination,operation,delta⟩
set_option genInjectivity false in
structure Network where
 states : List String
 transitions : List Transition

theorem Network.mk.inj {x0 x1 y0 y1} (h : Network.mk x0 x1 = Network.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Network.mk.inj_iff {x0 x1 y0 y1} : Network.mk x0 x1 = Network.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Network.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def makeNetwork (states : List String) (transitions : List Transition) : Except String Network :=
 if states.isEmpty || !distinct states then
 .error "polymer network requires distinct held states"
 else if transitions.any (fun row=>!(has states row.source) || !(has states row.destination)) then
 .error "polymer transition leaves the declared state support"
 else .ok ⟨states,transitions⟩
-- A branch's unseen carrier is the complement of its source visited tuple.
-- Removing exactly one newly visited state supplies the termination measure.
def takeLabel (key : String) (xs : List String) : Option {rest : List String // rest.length+1=xs.length} :=
 match xs with
 | []=>none
 | a::rest=>if key=a then some ⟨rest,rfl⟩ else
   match takeLabel key rest with
   | none=>none
   | some tail=>some ⟨a::tail.val,congrArg Nat.succ tail.property⟩
set_option genInjectivity false in
structure State where
 current : String
 unseen : List String

theorem State.mk.inj {x0 x1 y0 y1} (h : State.mk x0 x1 = State.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem State.mk.inj_iff {x0 x1 y0 y1} : State.mk x0 x1 = State.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact State.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl

def branchOrder : WellFoundedRelation State := invImage (fun s=>s.unseen.length) Nat.lt_wfRel
def branchSmaller (s : State) (next : String)
 (tail : {rest : List String // rest.length+1=s.unseen.length}) :
 branchOrder.rel ⟨next,tail.val⟩ s :=
 Nat.lt_of_lt_of_eq (Nat.lt_succ_self tail.val.length) tail.property
def walkBody (edges : List Transition) (terminal : String) (s : State)
 (recur : (next : State) → branchOrder.rel next s → List (List String)) : List (List String) :=
 if s.current=terminal then [[]]
 else edges.reverse.flatMap fun row=>
  if row.source=s.current then
   match takeLabel row.destination s.unseen with
   | none=>[]
   | some tail=>(recur ⟨row.destination,tail.val⟩ (branchSmaller s row.destination tail)).map (List.cons row.operation)
  else []
def walk (edges : List Transition) (terminal : String) : State → List (List String) :=
 branchOrder.wf.fix (walkBody edges terminal)
theorem walkEquation (edges : List Transition) (terminal : String) (s : State) :
 walk edges terminal s = walkBody edges terminal s (fun next _=>walk edges terminal next) := by
 unfold walk
 rw [WellFounded.fix_eq]
def wordLE : List String → List String → Bool
 | [],[]=>true
 | [],_::_=>true
 | _::_,[]=>false
 | a::as,b::bs=>if Text.equal a b then wordLE as bs else Text.le a b
def paths (network : Network) (source terminal : String) : Except String (List (List String)) :=
 if !(has network.states source) || !(has network.states terminal) then
 .error "path endpoints are outside the polymer network"
 else match takeLabel source network.states with
 | none=>.error "path endpoints are outside the polymer network"
 | some tail=>.ok (MolecularGraphRefinement.sortedRows wordLE (walk network.transitions terminal ⟨source,tail.val⟩))
def operationSupport (network : Network) : List String :=
 PredictionApplicability.sorted (PredictionApplicability.unique (network.transitions.map Transition.operation))
theorem emptyNetworkRejected (transitions : List Transition) : makeNetwork [] transitions =
 .error "polymer network requires distinct held states" := rfl
theorem transitionRetainsFields (source destination operation : String) (delta : List Delta) (row : Transition)
 (accepted : makeTransition source destination operation delta = .ok row) :
 row=⟨source,destination,operation,delta⟩ := by
 change (
 if source.isEmpty || destination.isEmpty || operation.isEmpty then
 Except.error "polymer transition requires held source, destination and operation"
 else if delta.any (fun row=>!(has ["retained","joined","released","transferred"] row.hand)) then
 Except.error "polymer carrier change requires a held orientation"
 else Except.ok (Transition.mk source destination operation delta)) = Except.ok row at accepted
 by_cases first : (source.isEmpty || destination.isEmpty || operation.isEmpty) = true
 · rw [ite_eq_left first] at accepted; cases accepted
 rw [ite_eq_right first] at accepted
 by_cases second : (delta.any (fun row=>!(has ["retained","joined","released","transferred"] row.hand))) = true
 · rw [ite_eq_left second] at accepted; cases accepted
 rw [ite_eq_right second] at accepted
 exact (Except.ok.inj accepted).symm
theorem networkRetainsFields (states : List String) (transitions : List Transition) (network : Network)
 (accepted : makeNetwork states transitions = .ok network) : network=⟨states,transitions⟩ := by
 change (
 if states.isEmpty || !distinct states then
 Except.error "polymer network requires distinct held states"
 else if transitions.any (fun row=>!(has states row.source) || !(has states row.destination)) then
 Except.error "polymer transition leaves the declared state support"
 else Except.ok (Network.mk states transitions)) = Except.ok network at accepted
 by_cases first : (states.isEmpty || !distinct states) = true
 · rw [ite_eq_left first] at accepted; cases accepted
 rw [ite_eq_right first] at accepted
 by_cases second : (transitions.any (fun row=>!(has states row.source) || !(has states row.destination))) = true
 · rw [ite_eq_left second] at accepted; cases accepted
 rw [ite_eq_right second] at accepted
 exact (Except.ok.inj accepted).symm
theorem terminalTrace (edges : List Transition) (terminal : String) (unseen : List String) :
 walk edges terminal ⟨terminal,unseen⟩ = [[]] := by
 rw [walkEquation]
 dsimp only [walkBody]
 rw [ite_eq_left rfl]
end SFT.Chemistry.PolymerGrowthNetwork
