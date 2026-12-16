import SFT.Chemistry.ChemicalEquilibrium
import SFT.Chemistry.ChemicalPhase
import SFT.Chemistry.SolutionSupport
namespace SFT.Chemistry.SolutionEquilibrium
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
set_option genInjectivity false in
structure Raw where
 dissolvedEvents : PositiveCount
 returnedEvents : PositiveCount
 solutionBoundary : HeldLabel

theorem Raw.mk.inj {x0 x1 x2 y0 y1 y2} (h : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Raw.mk x0 x1 x2 = Raw.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def admit (r : Raw) : Except String Raw :=
 if SFT.Host.Text.equal r.solutionBoundary.family "solution-boundary" then .ok r
 else .error "solution boundary is invalid"

set_option genInjectivity false in
structure Organization where
 solution : SolutionSupport.Record
 valid : SolutionSupport.admitted solution=true
 phase : ChemicalPhase.Record
 phaseBinding : solution.phase=phase.raw.identity
 sourceRecord : SFT.Host.Canonical.Value

theorem Organization.mk.inj {solution : SFT.Chemistry.SolutionSupport.Record} {valid : SFT.Chemistry.SolutionSupport.admitted solution = Bool.true} {phase : SFT.Chemistry.ChemicalPhase.Record} {phaseBinding : SFT.Chemistry.SolutionSupport.Record.phase solution = SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw phase)} {sourceRecord : SFT.Host.Canonical.Value} {solution_1 : SFT.Chemistry.SolutionSupport.Record} {valid_1 : SFT.Chemistry.SolutionSupport.admitted solution_1 = Bool.true} {phase_1 : SFT.Chemistry.ChemicalPhase.Record} {phaseBinding_1 : SFT.Chemistry.SolutionSupport.Record.phase solution_1 = SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw phase_1)} {sourceRecord_1 : SFT.Host.Canonical.Value} (h : Organization.mk solution valid phase phaseBinding sourceRecord = Organization.mk solution_1 valid_1 phase_1 phaseBinding_1 sourceRecord_1) :
    solution = solution_1 ∧ phase = phase_1 ∧ sourceRecord = sourceRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Organization.mk.inj_iff {solution : SFT.Chemistry.SolutionSupport.Record} {valid : SFT.Chemistry.SolutionSupport.admitted solution = Bool.true} {phase : SFT.Chemistry.ChemicalPhase.Record} {phaseBinding : SFT.Chemistry.SolutionSupport.Record.phase solution = SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw phase)} {sourceRecord : SFT.Host.Canonical.Value} {solution_1 : SFT.Chemistry.SolutionSupport.Record} {valid_1 : SFT.Chemistry.SolutionSupport.admitted solution_1 = Bool.true} {phase_1 : SFT.Chemistry.ChemicalPhase.Record} {phaseBinding_1 : SFT.Chemistry.SolutionSupport.Record.phase solution_1 = SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw phase_1)} {sourceRecord_1 : SFT.Host.Canonical.Value} :
    Organization.mk solution valid phase phaseBinding sourceRecord = Organization.mk solution_1 valid_1 phase_1 phaseBinding_1 sourceRecord_1 ↔ solution = solution_1 ∧ phase = phase_1 ∧ sourceRecord = sourceRecord_1 := by
  constructor
  · exact Organization.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure Record where
 raw : Raw
 accepted : admit raw=.ok raw
 organization : Organization
 recurrence : ChemicalEquilibrium.Recurrence
 dissolutionCount : raw.dissolvedEvents=recurrence.raw.forwardEvents
 returnCount : raw.returnedEvents=recurrence.raw.reverseEvents
 sameBoundary : raw.solutionBoundary=recurrence.boundary
 phaseConditions : recurrence.conditions=SFT.Host.Canonical.Value.array
  [.text organization.phase.boundary.temperature.label,.text organization.phase.boundary.pressure.label,
   .text organization.phase.raw.identity]
 capacitySupport : List HeldLabel
 dissolvedTest : String → HeldLabel → Bool
 saturation : ChemicalEquilibrium.stateCount dissolvedTest recurrence.beforeState=capacitySupport.length

theorem Record.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {organization : Organization} {recurrence : SFT.Chemistry.ChemicalEquilibrium.Recurrence} {dissolutionCount : Raw.dissolvedEvents raw = SFT.Chemistry.ChemicalEquilibrium.Raw.forwardEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence)} {returnCount : Raw.returnedEvents raw = SFT.Chemistry.ChemicalEquilibrium.Raw.reverseEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence)} {sameBoundary : Raw.solutionBoundary raw = SFT.Chemistry.ChemicalEquilibrium.Recurrence.boundary recurrence} {phaseConditions : SFT.Chemistry.ChemicalEquilibrium.Recurrence.conditions recurrence = SFT.Host.Canonical.Value.array [SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.temperature (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization)))), SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.pressure (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization)))), SFT.Host.Canonical.Value.text (SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw (Organization.phase organization)))]} {capacitySupport : List HeldLabel} {dissolvedTest : String → HeldLabel → Bool} {saturation : SFT.Chemistry.ChemicalEquilibrium.stateCount dissolvedTest (SFT.Chemistry.ChemicalEquilibrium.Recurrence.beforeState recurrence) = List.length capacitySupport} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {organization_1 : Organization} {recurrence_1 : SFT.Chemistry.ChemicalEquilibrium.Recurrence} {dissolutionCount_1 : Raw.dissolvedEvents raw_1 = SFT.Chemistry.ChemicalEquilibrium.Raw.forwardEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence_1)} {returnCount_1 : Raw.returnedEvents raw_1 = SFT.Chemistry.ChemicalEquilibrium.Raw.reverseEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence_1)} {sameBoundary_1 : Raw.solutionBoundary raw_1 = SFT.Chemistry.ChemicalEquilibrium.Recurrence.boundary recurrence_1} {phaseConditions_1 : SFT.Chemistry.ChemicalEquilibrium.Recurrence.conditions recurrence_1 = SFT.Host.Canonical.Value.array [SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.temperature (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization_1)))), SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.pressure (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization_1)))), SFT.Host.Canonical.Value.text (SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw (Organization.phase organization_1)))]} {capacitySupport_1 : List HeldLabel} {dissolvedTest_1 : String → HeldLabel → Bool} {saturation_1 : SFT.Chemistry.ChemicalEquilibrium.stateCount dissolvedTest_1 (SFT.Chemistry.ChemicalEquilibrium.Recurrence.beforeState recurrence_1) = List.length capacitySupport_1} (h : Record.mk raw accepted organization recurrence dissolutionCount returnCount sameBoundary phaseConditions capacitySupport dissolvedTest saturation = Record.mk raw_1 accepted_1 organization_1 recurrence_1 dissolutionCount_1 returnCount_1 sameBoundary_1 phaseConditions_1 capacitySupport_1 dissolvedTest_1 saturation_1) :
    raw = raw_1 ∧ organization = organization_1 ∧ recurrence = recurrence_1 ∧ capacitySupport = capacitySupport_1 ∧ dissolvedTest = dissolvedTest_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {organization : Organization} {recurrence : SFT.Chemistry.ChemicalEquilibrium.Recurrence} {dissolutionCount : Raw.dissolvedEvents raw = SFT.Chemistry.ChemicalEquilibrium.Raw.forwardEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence)} {returnCount : Raw.returnedEvents raw = SFT.Chemistry.ChemicalEquilibrium.Raw.reverseEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence)} {sameBoundary : Raw.solutionBoundary raw = SFT.Chemistry.ChemicalEquilibrium.Recurrence.boundary recurrence} {phaseConditions : SFT.Chemistry.ChemicalEquilibrium.Recurrence.conditions recurrence = SFT.Host.Canonical.Value.array [SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.temperature (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization)))), SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.pressure (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization)))), SFT.Host.Canonical.Value.text (SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw (Organization.phase organization)))]} {capacitySupport : List HeldLabel} {dissolvedTest : String → HeldLabel → Bool} {saturation : SFT.Chemistry.ChemicalEquilibrium.stateCount dissolvedTest (SFT.Chemistry.ChemicalEquilibrium.Recurrence.beforeState recurrence) = List.length capacitySupport} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {organization_1 : Organization} {recurrence_1 : SFT.Chemistry.ChemicalEquilibrium.Recurrence} {dissolutionCount_1 : Raw.dissolvedEvents raw_1 = SFT.Chemistry.ChemicalEquilibrium.Raw.forwardEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence_1)} {returnCount_1 : Raw.returnedEvents raw_1 = SFT.Chemistry.ChemicalEquilibrium.Raw.reverseEvents (SFT.Chemistry.ChemicalEquilibrium.Recurrence.raw recurrence_1)} {sameBoundary_1 : Raw.solutionBoundary raw_1 = SFT.Chemistry.ChemicalEquilibrium.Recurrence.boundary recurrence_1} {phaseConditions_1 : SFT.Chemistry.ChemicalEquilibrium.Recurrence.conditions recurrence_1 = SFT.Host.Canonical.Value.array [SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.temperature (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization_1)))), SFT.Host.Canonical.Value.text (SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ChemicalPhase.Boundary.pressure (SFT.Chemistry.ChemicalPhase.Record.boundary (Organization.phase organization_1)))), SFT.Host.Canonical.Value.text (SFT.Chemistry.ChemicalPhase.Raw.identity (SFT.Chemistry.ChemicalPhase.Record.raw (Organization.phase organization_1)))]} {capacitySupport_1 : List HeldLabel} {dissolvedTest_1 : String → HeldLabel → Bool} {saturation_1 : SFT.Chemistry.ChemicalEquilibrium.stateCount dissolvedTest_1 (SFT.Chemistry.ChemicalEquilibrium.Recurrence.beforeState recurrence_1) = List.length capacitySupport_1} :
    Record.mk raw accepted organization recurrence dissolutionCount returnCount sameBoundary phaseConditions capacitySupport dissolvedTest saturation = Record.mk raw_1 accepted_1 organization_1 recurrence_1 dissolutionCount_1 returnCount_1 sameBoundary_1 phaseConditions_1 capacitySupport_1 dissolvedTest_1 saturation_1 ↔ raw = raw_1 ∧ organization = organization_1 ∧ recurrence = recurrence_1 ∧ capacitySupport = capacitySupport_1 ∧ dissolvedTest = dissolvedTest_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


theorem solventAndSoluteRetained (r : Record) :
 (∃ row∈r.organization.solution.rows, row.role=SolutionSupport.Role.solvent) ∧
 (∃ row∈r.organization.solution.rows, row.role=SolutionSupport.Role.solute) := by
 have h := (SolutionSupport.admittedExactly _).mp r.organization.valid
 exact ⟨(SolutionSupport.hasRoleExactly _ _).mp h.2.2.2.1,
 (SolutionSupport.hasRoleExactly _ _).mp h.2.2.2.2⟩

theorem everyComponentInHeldPhase (r : Record) (row : SolutionSupport.Row)
 (held : row∈r.organization.solution.rows) : row.phase=r.organization.phase.raw.identity :=
 (SolutionSupport.sourcePhaseRetained _ r.organization.valid row held).trans r.organization.phaseBinding

def capacity (r : Record) := r.capacitySupport.length

theorem bothPathsRemainActive (r : Record) :
 0<r.raw.dissolvedEvents.value ∧ 0<r.raw.returnedEvents.value :=
 ⟨r.raw.dissolvedEvents.positive,r.raw.returnedEvents.positive⟩

theorem dissolutionReturnBalance (r : Record) : r.raw.dissolvedEvents.value=r.raw.returnedEvents.value := by
 rw [r.dissolutionCount,r.returnCount]
 exact ChemicalEquilibrium.completePairedCounts _

theorem equalRatesAtSaturation (r : Record) (clock : PositiveCount) :
 SFT.Mathematics.ExactRatioRelations.ratio r.raw.dissolvedEvents.value clock.value r.raw.dissolvedEvents.positive clock.positive=
 SFT.Mathematics.ExactRatioRelations.ratio r.raw.returnedEvents.value clock.value r.raw.returnedEvents.positive clock.positive := by
 rw [r.dissolutionCount,r.returnCount]
 exact ChemicalEquilibrium.pairedRatesEqual _ _

theorem dissolvedCompositionRecurs (r : Record) :
 r.recurrence.raw.composition=r.recurrence.compositionClass
  (ChemicalEquilibrium.compositionSignature r.recurrence.tests r.recurrence.afterState) :=
 ChemicalEquilibrium.retainedCompositionClass _

theorem completeDissolvedCountRecurs (r : Record) :
 ChemicalEquilibrium.stateCount r.dissolvedTest r.recurrence.beforeState=
 ChemicalEquilibrium.stateCount r.dissolvedTest r.recurrence.afterState :=
 ChemicalEquilibrium.closedStateRecurs _ _ _ r.recurrence.closedAccounting _

theorem finiteSaturationRetained (r : Record) :
 ChemicalEquilibrium.stateCount r.dissolvedTest r.recurrence.afterState=capacity r :=
 (completeDissolvedCountRecurs r).symm.trans r.saturation

theorem noPostRecurrenceExcess (r : Record)
 (excess : capacity r<ChemicalEquilibrium.stateCount r.dissolvedTest r.recurrence.afterState) : False := by
 rw [finiteSaturationRetained] at excess
 exact Nat.lt_irrefl _ excess

def sourceRecord (r : Record) :=
 (r.raw,r.organization.solution,r.organization.phase.raw,
  r.organization.phase.boundary.temperature,r.organization.phase.boundary.pressure,
  r.organization.sourceRecord,r.capacitySupport,
  ChemicalEquilibrium.history (r.recurrence.first::r.recurrence.rest))

theorem allOpposedCarrierChangesPair (r : Record) (test : String → HeldLabel → Bool) :
 ChemicalEquilibrium.departing test (ChemicalEquilibrium.completeTransfers (r.recurrence.first::r.recurrence.rest))=
 ChemicalEquilibrium.arriving test (ChemicalEquilibrium.completeTransfers (r.recurrence.first::r.recurrence.rest)) :=
 ChemicalEquilibrium.everyFiniteRecurrenceNoDrift _ _

theorem base (pair : ChemicalEquilibrium.Pair) :
 ChemicalEquilibrium.history [pair]=[(pair.forward.trace,pair.backward.trace)] :=
 ChemicalEquilibrium.baseTrace _

theorem successorRetainsEveryPair (r : Record) (next : ChemicalEquilibrium.Pair) :
 ChemicalEquilibrium.history ((r.recurrence.first::r.recurrence.rest)++[next])=
 ChemicalEquilibrium.history (r.recurrence.first::r.recurrence.rest)++[(next.forward.trace,next.backward.trace)] :=
 ChemicalEquilibrium.successorTrace _ _

theorem successorBalance (r : Record) (next : ChemicalEquilibrium.Pair) (test : String → HeldLabel → Bool) :
 ChemicalEquilibrium.departing test (ChemicalEquilibrium.completeTransfers ((r.recurrence.first::r.recurrence.rest)++[next]))=
 ChemicalEquilibrium.arriving test (ChemicalEquilibrium.completeTransfers ((r.recurrence.first::r.recurrence.rest)++[next])) :=
 ChemicalEquilibrium.successorNoDrift _ _ _

theorem successorDissolvedClass (r : Record) (next : ChemicalEquilibrium.Pair)
 (after : List (String × HeldLabel))
 (accounting : ∀ test, ChemicalEquilibrium.stateCount test r.recurrence.beforeState+
  ChemicalEquilibrium.arriving test (ChemicalEquilibrium.completeTransfers ((r.recurrence.first::r.recurrence.rest)++[next]))=
  ChemicalEquilibrium.stateCount test after+
  ChemicalEquilibrium.departing test (ChemicalEquilibrium.completeTransfers ((r.recurrence.first::r.recurrence.rest)++[next]))) :
 r.recurrence.compositionClass (ChemicalEquilibrium.compositionSignature r.recurrence.tests r.recurrence.beforeState)=
 r.recurrence.compositionClass (ChemicalEquilibrium.compositionSignature r.recurrence.tests after) :=
 ChemicalEquilibrium.successorStateClass _ _ _ _ accounting _ _

theorem successorSaturation (r : Record) (next : ChemicalEquilibrium.Pair)
 (after : List (String × HeldLabel))
 (accounting : ∀ test, ChemicalEquilibrium.stateCount test r.recurrence.beforeState+
  ChemicalEquilibrium.arriving test (ChemicalEquilibrium.completeTransfers ((r.recurrence.first::r.recurrence.rest)++[next]))=
  ChemicalEquilibrium.stateCount test after+
  ChemicalEquilibrium.departing test (ChemicalEquilibrium.completeTransfers ((r.recurrence.first::r.recurrence.rest)++[next]))) :
 ChemicalEquilibrium.stateCount r.dissolvedTest after=capacity r :=
 (ChemicalEquilibrium.closedStateRecurs _ _ _ accounting _).symm.trans r.saturation

def originalRaw : Raw := ⟨⟨2,by decide⟩,⟨2,by decide⟩,⟨"solution-boundary","vessel-one",rfl,rfl⟩⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl
end SFT.Chemistry.SolutionEquilibrium
