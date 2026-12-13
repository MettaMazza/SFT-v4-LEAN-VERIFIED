import SFT.Chemistry.CatalystCycle
import SFT.Chemistry.ReactionActivation
import SFT.Chemistry.ReactionThermochemistry
namespace SFT.Chemistry.CatalyticPathway
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
set_option genInjectivity false in
structure Path where
 activation : ReactionActivation.Path
 conditions : HeldLabel
 energies : List ReactionThermochemistry.Record
 completeEnergySteps : energies.map (fun e => e.reaction)=activation.mechanism.steps.map (fun s => s.reaction)
 sameConditions : ∀ e∈energies, e.raw.conditions=conditions

theorem Path.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Path.mk x0 x1 x2 x3 x4 = Path.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, HEq.rfl⟩

theorem Path.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Path.mk x0 x1 x2 x3 x4 = Path.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  constructor
  · exact Path.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def support (p : Path) := ReactionActivation.increment p.activation

def lower (original alternative : Path) : Bool := decide (support alternative<support original)

theorem lowerExactly (original alternative : Path) :
 lower original alternative=true ↔ support alternative<support original := by
 unfold lower
 constructor
 · exact of_decide_eq_true
 · exact decide_eq_true

theorem cannotSelectHigher (original alternative : Path)
 (held : support original≤support alternative) : lower original alternative=false := by
 unfold lower
 exact decide_eq_false (Nat.not_lt_of_ge held)

theorem cannotSelectTie (original alternative : Path) (same : support original=support alternative) :
 lower original alternative=false := cannotSelectHigher _ _ (Nat.le_of_eq same)

set_option genInjectivity false in
structure Comparison where
 original : Path
 alternative : Path
 sameInitial : original.activation.mechanism.firstState=alternative.activation.mechanism.firstState
 sameTerminal : original.activation.mechanism.finalState=alternative.activation.mechanism.finalState
 sameReaction : original.activation.mechanism.overall=alternative.activation.mechanism.overall
 sameConditions : original.conditions=alternative.conditions
 sameReference : original.activation.reference=alternative.activation.reference
 cycle : CatalystCycle.Cycle
 before : List ReactionMechanism.Step
 after : List ReactionMechanism.Step
 cycleIncluded : alternative.activation.mechanism.mechanism.raw.steps=before++(cycle.steps++after)

theorem Comparison.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} (h : Comparison.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Comparison.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10) : x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ HEq x6 y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ HEq x10 y10 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, HEq.rfl, HEq.rfl, HEq.rfl, HEq.rfl, rfl, rfl, rfl, HEq.rfl⟩

theorem Comparison.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10} : Comparison.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 = Comparison.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 ↔ x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ HEq x6 y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ HEq x10 y10 := by
  constructor
  · exact Comparison.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩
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
    rfl


theorem sameOverallReaction (p : Comparison) :
 p.original.activation.mechanism.mechanism.raw.overall=p.alternative.activation.mechanism.mechanism.raw.overall := by
 rw [← p.original.activation.mechanism.overallBinding,← p.alternative.activation.mechanism.overallBinding,p.sameReaction]

theorem originalIntermediatesCancel (p : Comparison) :
 p.original.activation.mechanism.firstState::ReactionMechanism.outputs p.original.activation.mechanism.mechanism.raw.steps=
 ReactionMechanism.inputs p.original.activation.mechanism.mechanism.raw.steps++[p.original.activation.mechanism.finalState] :=
 ReactionMechanism.internalStatesCancel _

theorem alternativeIntermediatesCancel (p : Comparison) :
 p.original.activation.mechanism.firstState::ReactionMechanism.outputs p.alternative.activation.mechanism.mechanism.raw.steps=
 ReactionMechanism.inputs p.alternative.activation.mechanism.mechanism.raw.steps++[p.original.activation.mechanism.finalState] := by
 rw [p.sameInitial,p.sameTerminal]
 exact ReactionMechanism.internalStatesCancel _

theorem everyStepBalanced (p : Path) (step : ReactionMechanism.BoundStep)
 (held : step∈p.activation.mechanism.steps) (test : HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionIdentity.flows step.reaction.placements)=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionIdentity.flows step.reaction.placements) :=
 ReactionMechanism.eachStepConserves _ _

theorem completePathBalanced (p : Path) (test : HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionMechanism.chemicalFlows p.activation.mechanism.steps)=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionMechanism.chemicalFlows p.activation.mechanism.steps) :=
 ReactionMechanism.wholeMechanismConserves _ _

theorem catalystReturns (p : Comparison) : p.cycle.raw.entering=p.cycle.raw.leaving :=
 CatalystCycle.exactCarrierReturn _

theorem completeCycleRetained (p : Comparison) :
 p.alternative.activation.mechanism.mechanism.raw.steps=p.before++(p.cycle.steps++p.after) := p.cycleIncluded

theorem activationIsLeast (p : Path) (added : Nat)
 (crosses : ReactionActivation.count (ReactionActivation.peak p.activation)≤added+ReactionActivation.count p.activation.first) :
 support p≤added := ReactionActivation.leastCrossing _ _ crosses

theorem activationReachesEveryState (p : Path) (state : ReactionActivation.State)
 (held : state∈p.activation.first::p.activation.rest) :
 ReactionActivation.count state≤support p+ReactionActivation.count p.activation.first :=
 ReactionActivation.everyBoundaryReached _ _ held

theorem activationPeakRetained (p : Path) :
 ReactionActivation.peak p.activation∈p.activation.first::p.activation.rest := ReactionActivation.peakIsSourceBoundary _

set_option genInjectivity false in
structure Selected where
 comparison : Comparison
 accepted : lower comparison.original comparison.alternative=true

theorem Selected.mk.inj {x0 x1 y0 y1} (h : Selected.mk x0 x1 = Selected.mk y0 y1) : x0 = y0 ∧ HEq x1 y1 := by
  cases h
  exact ⟨rfl, HEq.rfl⟩

theorem Selected.mk.inj_iff {x0 x1 y0 y1} : Selected.mk x0 x1 = Selected.mk y0 y1 ↔ x0 = y0 ∧ HEq x1 y1 := by
  constructor
  · exact Selected.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


theorem selectedStrictlyLower (p : Selected) : support p.comparison.alternative<support p.comparison.original :=
 (lowerExactly _ _).mp p.accepted

theorem selectedOriginalSupportNotMinimal (p : Selected) :
 ¬support p.comparison.original≤support p.comparison.alternative := Nat.not_le_of_lt (selectedStrictlyLower p)

def sourceTrace (p : Comparison) :=
 (ReactionMechanism.retainedStepHistory p.original.activation.mechanism.steps,
 ReactionMechanism.retainedStepHistory p.alternative.activation.mechanism.steps,
 p.original.activation.first::p.original.activation.rest,
 p.alternative.activation.first::p.alternative.activation.rest,
 p.original.energies,p.alternative.energies,p.original.conditions,p.cycle.sourceRecord)

-- A balanced extension returning to the existing endpoint keeps that endpoint.
theorem balancedExtensionEndpoints (p : Path) (cycle : CatalystCycle.Cycle)
 (atEndpoint : p.activation.mechanism.finalState=cycle.raw.entering.label) :
 ReactionMechanism.Chain p.activation.mechanism.firstState p.activation.mechanism.finalState
 (p.activation.mechanism.mechanism.raw.steps++cycle.steps) := by
 have h := CatalystCycle.closedCarrierPath cycle
 rw [← atEndpoint] at h
 exact CatalystCycle.composeCatalyticSegments p.activation.mechanism.chain h

theorem balancedExtensionCancellation (p : Path) (cycle : CatalystCycle.Cycle)
 (atEndpoint : p.activation.mechanism.finalState=cycle.raw.entering.label) :
 p.activation.mechanism.firstState::ReactionMechanism.outputs (p.activation.mechanism.mechanism.raw.steps++cycle.steps)=
 ReactionMechanism.inputs (p.activation.mechanism.mechanism.raw.steps++cycle.steps)++[p.activation.mechanism.finalState] :=
 ReactionMechanism.completeEndpointCancellation (balancedExtensionEndpoints p cycle atEndpoint)

theorem energySuccessor (energies : List ReactionThermochemistry.Record) (next : ReactionThermochemistry.Record) :
 (energies++[next]).map (fun e => e.reaction)=energies.map (fun e => e.reaction)++[next.reaction] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

theorem activationSuccessor (p : Path) (fresh : ReactionActivation.State) :
 ReactionActivation.count (ReactionActivation.maximum p.activation.first (p.activation.rest++[fresh]))-
 ReactionActivation.count p.activation.first=
 if ReactionActivation.count (ReactionActivation.peak p.activation)<ReactionActivation.count fresh then
 ReactionActivation.count fresh-ReactionActivation.count p.activation.first else support p :=
 ReactionActivation.successorIncrement _ _

theorem everyPriorStateRetained (p : Path) (fresh old : ReactionActivation.State)
 (held : old∈p.activation.first::p.activation.rest) : old∈p.activation.first::(p.activation.rest++[fresh]) :=
 ReactionActivation.successorRetainsPrior _ _ _ held

theorem completeChemicalSuccessor (steps : List ReactionMechanism.BoundStep) (next : ReactionMechanism.BoundStep) :
 ReactionMechanism.retainedStepHistory (steps++[next])=
 ReactionMechanism.retainedStepHistory steps++[(next.step,next.reaction.trace)] :=
 ReactionMechanism.sourceSuccessor _ _
end SFT.Chemistry.CatalyticPathway
