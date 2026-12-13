import SFT.Computation.ApproximateError
import SFT.Computation.ApproximateDistinctions
import SFT.Computation.ResourceRecord
namespace SFT.Computation.ApproximateTrace
open ApproximateBound ApproximateError NumericalTrace StateTransition StateComposition
open SFT.Mathematics OptimizationSelection ProbabilityObservations GeometryTopology
open SFT.InformationScience ConservationLedger

set_option genInjectivity false in
structure Certificate where
  candidates : List String
  verdicts : Verdicts
  feasible : List String
  feasibility : feasibleCarrier candidates verdicts = .ok feasible
  preferred : Preference
  preferenceAdmission : preferenceValid feasible preferred = true
  objectives : ObjectiveRows
  objectiveCoverage : ∀ candidate, candidate ∈ feasible → ∃ cells, (candidate,cells) ∈ objectives
  objectiveDomain : ∀ row, row ∈ objectives → row.1 ∈ feasible
  bound : BoundRecord objectives
  optimumHeld : bound.optimum ∈ OptimizationSelection.retained feasible preferred
  exactObservation : Observation
  objectiveIdentity : ∀ row, row ∈ objectives → image exactObservation row.1 = some (toString row.2)
  exactAdmission : validateTransformation feasible exactObservation = .ok exactObservation
  approximateObservation : Observation
  approximateAdmission : validateTransformation feasible approximateObservation = .ok approximateObservation
  system : System
  systemAdmission : create system.states system.actions system.transitions = .ok system
  initial : String
  initialHeld : initial ∈ system.states
  actions : List String
  before : List String
  terminal : String
  path : Path system initial actions before terminal
  values : ValueTable
  priorRecords : List NumericalTrace.Record
  prior : Records values [.positive (referenceValue objectives bound)] before priorRecords
  outputRow : SFT.InformationScience.EncodingMaps.lookupFirst values terminal = some [.positive (candidateValue objectives bound)]
  occupied : List String
  resources : ResourceRecord.Ledger
  resourceAdmission : ResourceRecord.resourceLedger (before++[terminal]) occupied = .ok resources

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ HEq x8 y8 ∧ HEq x9 y9 ∧ HEq x10 y10 ∧ x11 = y11 ∧ HEq x12 y12 ∧ HEq x13 y13 ∧ x14 = y14 ∧ HEq x15 y15 ∧ x16 = y16 ∧ HEq x17 y17 ∧ x18 = y18 ∧ HEq x19 y19 ∧ x20 = y20 ∧ x21 = y21 ∧ x22 = y22 ∧ HEq x23 y23 ∧ x24 = y24 ∧ x25 = y25 ∧ HEq x26 y26 ∧ HEq x27 y27 ∧ x28 = y28 ∧ x29 = y29 ∧ HEq x30 y30 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, rfl, HEq.rfl, rfl, HEq.rfl, HEq.rfl, HEq.rfl, HEq.rfl, rfl, HEq.rfl, HEq.rfl, rfl, HEq.rfl, rfl, HEq.rfl, rfl, HEq.rfl, rfl, rfl, rfl, HEq.rfl, rfl, rfl, HEq.rfl, HEq.rfl, rfl, rfl, HEq.rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 x16 x17 x18 x19 x20 x21 x22 x23 x24 x25 x26 x27 x28 x29 x30 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 y16 y17 y18 y19 y20 y21 y22 y23 y24 y25 y26 y27 y28 y29 y30 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ HEq x8 y8 ∧ HEq x9 y9 ∧ HEq x10 y10 ∧ x11 = y11 ∧ HEq x12 y12 ∧ HEq x13 y13 ∧ x14 = y14 ∧ HEq x15 y15 ∧ x16 = y16 ∧ HEq x17 y17 ∧ x18 = y18 ∧ HEq x19 y19 ∧ x20 = y20 ∧ x21 = y21 ∧ x22 = y22 ∧ HEq x23 y23 ∧ x24 = y24 ∧ x25 = y25 ∧ HEq x26 y26 ∧ HEq x27 y27 ∧ x28 = y28 ∧ x29 = y29 ∧ HEq x30 y30 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27, h28, h29, h30⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    cases h9
    cases h10
    cases h11
    cases h12
    cases h13
    cases h14
    cases h15
    cases h16
    cases h17
    cases h18
    cases h19
    cases h20
    cases h21
    cases h22
    cases h23
    cases h24
    cases h25
    cases h26
    cases h27
    cases h28
    cases h29
    cases h30
    rfl


def resultRecords (c : Certificate) : List NumericalTrace.Record :=
  c.priorRecords ++ [(c.terminal,[.positive (candidateValue c.objectives c.bound)],[errorRow c.objectives c.bound])]

theorem candidateFeasible (c : Certificate) : c.bound.candidate ∈ c.feasible :=
  c.objectiveDomain _ c.bound.candidateRow

theorem optimumUneliminated (c : Certificate) :
    c.bound.optimum ∈ c.feasible ∧ ∀ better, ¬ (better,c.bound.optimum) ∈ c.preferred :=
  (retainedMembership _ _ _).mp c.optimumHeld

theorem originalObjective (c : Certificate) :
    image c.exactObservation c.bound.candidate = some (toString c.bound.candidateCells) ∧
    image c.exactObservation c.bound.optimum = some (toString c.bound.optimumCells) :=
  ⟨c.objectiveIdentity _ c.bound.candidateRow,c.objectiveIdentity _ c.bound.optimumRow⟩

theorem completeRecords (c : Certificate) :
    Records c.values [.positive (referenceValue c.objectives c.bound)] (c.before++[c.terminal]) (resultRecords c) :=
  appendTerminal _ _ _ _ _ _ c.prior c.outputRow

theorem actualExecution (c : Certificate) :
    run c.system c.initial c.actions = .ok (c.before++[c.terminal]) :=
  (runAdmission _ _ _ _).mpr ⟨c.initialHeld,(runFromMeaning _ _ _ _).mpr (pathExecution _ _ _ _ _ c.path)⟩

theorem observedExecution (c : Certificate) :
    records c.values [.positive (referenceValue c.objectives c.bound)] (c.before++[c.terminal]) = some (resultRecords c) :=
  replay _ _ _ _ (completeRecords c)

theorem allStateIdentities (c : Certificate) :
    (resultRecords c).map Prod.fst = c.before++[c.terminal] :=
  identityTrace _ _ _ _ (completeRecords c)

theorem fullResourceTrace (c : Certificate) :
    c.resources.timeTrace.map Prod.snd = c.before++[c.terminal] ∧
    c.resources.spaceSupport = c.occupied ∧
    c.resources.timeCount = c.actions.length+1 ∧
    c.resources.spaceCount = c.occupied.length := by
  have r := ResourceRecord.recordReconstructs _ _ _ c.resourceAdmission
  exact ⟨r.1,r.2.1,ResourceRecord.executionObservationCount _ _ _ _ _ _ (actualExecution c) c.resourceAdmission,r.2.2.2⟩

theorem observationCount (c : Certificate) : (resultRecords c).length = c.actions.length+1 :=
  nativeCount _ _ _ _ _ _ _ (actualExecution c) (observedExecution c)

theorem sourceCompleteDistinctions (c : Certificate) (pair : Pair)
    (source : pair ∈ ConservationLedger.retained c.feasible c.exactObservation) :
    pair ∈ ApproximateDistinctions.lost c.feasible c.exactObservation c.approximateObservation ∨
    pair ∈ ApproximateDistinctions.kept c.feasible c.exactObservation c.approximateObservation :=
  ApproximateDistinctions.completeLedger _ _ _ _ source

-- Identity, serial continuation and successor retain the same error reference
-- and include the exact next bound observation; every occupied cell is retained.
theorem identityObservation (rows : ObjectiveRows) (bound : BoundRecord rows) (table : ValueTable)
    (system : System) (state : String) (held : state ∈ system.states)
    (registered : SFT.InformationScience.EncodingMaps.lookupFirst table state = some [.positive (candidateValue rows bound)]) :
    run system state [] = .ok [state] ∧
    records table [.positive (referenceValue rows bound)] [state] =
      some [(state,[.positive (candidateValue rows bound)],[errorRow rows bound])] := by
  constructor
  · exact (runAdmission _ _ _ _).mpr ⟨held,rfl⟩
  · exact terminalObservation _ _ _ _ registered

theorem serialRecords (c : Certificate) (more : List String) (extra : List NumericalTrace.Record)
    (continuation : Records c.values [.positive (referenceValue c.objectives c.bound)] more extra) :
    Records c.values [.positive (referenceValue c.objectives c.bound)]
      ((c.before++[c.terminal])++more) (resultRecords c++extra) :=
  composition _ _ _ _ _ _ (completeRecords c) continuation

theorem successorObservation (c : Certificate) (next action : String)
    (edge : step c.system c.terminal action = .ok next)
    (registered : SFT.InformationScience.EncodingMaps.lookupFirst c.values next =
      some [.positive (candidateValue c.objectives c.bound)]) :
    run c.system c.initial (c.actions++[action]) = .ok ((c.before++[c.terminal])++[next]) ∧
    records c.values [.positive (referenceValue c.objectives c.bound)] ((c.before++[c.terminal])++[next]) =
      some (resultRecords c++[(next,[.positive (candidateValue c.objectives c.bound)],[errorRow c.objectives c.bound])]) :=
  updateSuccessor _ _ _ _ _ _ _ _ _ c.initialHeld c.path (completeRecords c) action edge _ _ registered (exactError _ _)

theorem successorChangedCandidate (c : Certificate) (newRows : ObjectiveRows) (nextBound : BoundRecord newRows)
    (sameReference : referenceValue newRows nextBound = referenceValue c.objectives c.bound)
    (next action : String) (edge : step c.system c.terminal action = .ok next)
    (registered : SFT.InformationScience.EncodingMaps.lookupFirst c.values next =
      some [.positive (candidateValue newRows nextBound)]) :
    run c.system c.initial (c.actions++[action]) = .ok ((c.before++[c.terminal])++[next]) ∧
    records c.values [.positive (referenceValue c.objectives c.bound)] ((c.before++[c.terminal])++[next]) =
      some (resultRecords c++[(next,[.positive (candidateValue newRows nextBound)],[errorRow newRows nextBound])]) := by
  have error := exactError newRows nextBound
  rw [sameReference] at error
  exact updateSuccessor _ _ _ _ _ _ _ _ _ c.initialHeld c.path (completeRecords c) action edge _ _ registered error

end SFT.Computation.ApproximateTrace
