import SFT.Chemistry.ReactionMechanism
import SFT.Chemistry.ReactionRate
namespace SFT.Chemistry.CatalystCycle
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
set_option genInjectivity false in
structure Raw where
 entering : HeldLabel
 leaving : HeldLabel
 steps : PositiveCount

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
 if !(SFT.Host.Text.equal r.entering.family "chemical-carrier") || !decide (r.entering=r.leaving) then
 .error "cycle carrier must return with exact identity" else .ok r

theorem acceptedIdentity (r : Raw) (accepted : admit r=.ok r) : r.entering=r.leaving := by
 cases h : decide (r.entering=r.leaving)
 · unfold admit at accepted
   rw [h] at accepted
   cases f : !(SFT.Host.Text.equal r.entering.family "chemical-carrier") <;> rw [f] at accepted <;> cases accepted
 · exact of_decide_eq_true h

set_option genInjectivity false in
structure Cycle where
 raw : Raw
 accepted : admit raw=.ok raw
 steps : List ReactionMechanism.Step
 completeSteps : steps.length=raw.steps.value
 chemicalSteps : List ReactionMechanism.BoundStep
 completeChemicalSteps : chemicalSteps.map ReactionMechanism.BoundStep.step=steps
 path : ReactionMechanism.Chain raw.entering.label raw.leaving.label steps
 sourceRecord : SFT.Host.Canonical.Value

theorem Cycle.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {steps : List SFT.Chemistry.ReactionMechanism.Step} {completeSteps : List.length steps = SFT.Physics.CapabilityValues.PositiveCount.value (Raw.steps raw)} {chemicalSteps : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeChemicalSteps : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step chemicalSteps = steps} {path : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering raw)) (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.leaving raw)) steps} {sourceRecord : SFT.Host.Canonical.Value} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {steps_1 : List SFT.Chemistry.ReactionMechanism.Step} {completeSteps_1 : List.length steps_1 = SFT.Physics.CapabilityValues.PositiveCount.value (Raw.steps raw_1)} {chemicalSteps_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeChemicalSteps_1 : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step chemicalSteps_1 = steps_1} {path_1 : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering raw_1)) (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.leaving raw_1)) steps_1} {sourceRecord_1 : SFT.Host.Canonical.Value} (h : Cycle.mk raw accepted steps completeSteps chemicalSteps completeChemicalSteps path sourceRecord = Cycle.mk raw_1 accepted_1 steps_1 completeSteps_1 chemicalSteps_1 completeChemicalSteps_1 path_1 sourceRecord_1) :
    raw = raw_1 ∧ steps = steps_1 ∧ chemicalSteps = chemicalSteps_1 ∧ sourceRecord = sourceRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Cycle.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {steps : List SFT.Chemistry.ReactionMechanism.Step} {completeSteps : List.length steps = SFT.Physics.CapabilityValues.PositiveCount.value (Raw.steps raw)} {chemicalSteps : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeChemicalSteps : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step chemicalSteps = steps} {path : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering raw)) (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.leaving raw)) steps} {sourceRecord : SFT.Host.Canonical.Value} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {steps_1 : List SFT.Chemistry.ReactionMechanism.Step} {completeSteps_1 : List.length steps_1 = SFT.Physics.CapabilityValues.PositiveCount.value (Raw.steps raw_1)} {chemicalSteps_1 : List SFT.Chemistry.ReactionMechanism.BoundStep} {completeChemicalSteps_1 : List.map SFT.Chemistry.ReactionMechanism.BoundStep.step chemicalSteps_1 = steps_1} {path_1 : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering raw_1)) (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.leaving raw_1)) steps_1} {sourceRecord_1 : SFT.Host.Canonical.Value} :
    Cycle.mk raw accepted steps completeSteps chemicalSteps completeChemicalSteps path sourceRecord = Cycle.mk raw_1 accepted_1 steps_1 completeSteps_1 chemicalSteps_1 completeChemicalSteps_1 path_1 sourceRecord_1 ↔ raw = raw_1 ∧ steps = steps_1 ∧ chemicalSteps = chemicalSteps_1 ∧ sourceRecord = sourceRecord_1 := by
  constructor
  · exact Cycle.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


theorem exactCarrierReturn (c : Cycle) : c.raw.entering=c.raw.leaving := acceptedIdentity _ c.accepted

theorem closedCarrierPath (c : Cycle) :
 ReactionMechanism.Chain c.raw.entering.label c.raw.entering.label c.steps := by
 have same := congrArg (fun x : HeldLabel => x.label) (exactCarrierReturn c)
 have h := c.path
 rw [← same] at h
 exact h

theorem completeCycleCancellation (c : Cycle) :
 c.raw.entering.label::ReactionMechanism.outputs c.steps=
 ReactionMechanism.inputs c.steps++[c.raw.entering.label] :=
 ReactionMechanism.completeEndpointCancellation (closedCarrierPath c)

theorem positiveCycleSupport (c : Cycle) : 0<c.steps.length := by
 rw [c.completeSteps]
 exact c.raw.steps.positive

theorem completeCycleCarrierConservation (c : Cycle) (test : HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionMechanism.chemicalFlows c.chemicalSteps)=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionMechanism.chemicalFlows c.chemicalSteps) :=
 ReactionMechanism.wholeMechanismConserves _ _

def cyclesTrace (cycles : List Cycle) := cycles.map fun c => (c.raw.entering,c.steps,c.raw.leaving,c.sourceRecord)

theorem oneCycleBase (c : Cycle) : cyclesTrace [c]=[(c.raw.entering,c.steps,c.raw.leaving,c.sourceRecord)] := rfl

theorem appendRetainsFullCycles (cycles : List Cycle) (c : Cycle) :
 cyclesTrace (cycles++[c])=cyclesTrace cycles++[(c.raw.entering,c.steps,c.raw.leaving,c.sourceRecord)] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

-- The actual source comparison retains more completed reaction recurrences
-- at the same positive interval, not a fitted catalytic rate coefficient.
set_option genInjectivity false in
structure RecurrenceExtension where
 before : ReactionRate.Observation
 event : ReactionRate.Event
 sameReaction : event.reactionIdentity=before.reactionIdentity
 cycle : Cycle
 cycleInEvent : cycle.raw.entering∈event.transition.trace.raw.conservedCarriers

theorem RecurrenceExtension.mk.inj {before : SFT.Chemistry.ReactionRate.Observation} {event : SFT.Chemistry.ReactionRate.Event} {sameReaction : SFT.Chemistry.ReactionRate.Event.reactionIdentity event = SFT.Chemistry.ReactionRate.Observation.reactionIdentity before} {cycle : Cycle} {cycleInEvent : Raw.entering (Cycle.raw cycle) ∈ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionRate.Event.transition event)))} {before_1 : SFT.Chemistry.ReactionRate.Observation} {event_1 : SFT.Chemistry.ReactionRate.Event} {sameReaction_1 : SFT.Chemistry.ReactionRate.Event.reactionIdentity event_1 = SFT.Chemistry.ReactionRate.Observation.reactionIdentity before_1} {cycle_1 : Cycle} {cycleInEvent_1 : Raw.entering (Cycle.raw cycle_1) ∈ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionRate.Event.transition event_1)))} (h : RecurrenceExtension.mk before event sameReaction cycle cycleInEvent = RecurrenceExtension.mk before_1 event_1 sameReaction_1 cycle_1 cycleInEvent_1) :
    before = before_1 ∧ event = event_1 ∧ cycle = cycle_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem RecurrenceExtension.mk.inj_iff {before : SFT.Chemistry.ReactionRate.Observation} {event : SFT.Chemistry.ReactionRate.Event} {sameReaction : SFT.Chemistry.ReactionRate.Event.reactionIdentity event = SFT.Chemistry.ReactionRate.Observation.reactionIdentity before} {cycle : Cycle} {cycleInEvent : Raw.entering (Cycle.raw cycle) ∈ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionRate.Event.transition event)))} {before_1 : SFT.Chemistry.ReactionRate.Observation} {event_1 : SFT.Chemistry.ReactionRate.Event} {sameReaction_1 : SFT.Chemistry.ReactionRate.Event.reactionIdentity event_1 = SFT.Chemistry.ReactionRate.Observation.reactionIdentity before_1} {cycle_1 : Cycle} {cycleInEvent_1 : Raw.entering (Cycle.raw cycle_1) ∈ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (SFT.Chemistry.ReactionRate.Event.transition event_1)))} :
    RecurrenceExtension.mk before event sameReaction cycle cycleInEvent = RecurrenceExtension.mk before_1 event_1 sameReaction_1 cycle_1 cycleInEvent_1 ↔ before = before_1 ∧ event = event_1 ∧ cycle = cycle_1 := by
  constructor
  · exact RecurrenceExtension.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def after (r : RecurrenceExtension) := ReactionRate.appendEvent r.before r.event r.sameReaction

theorem increasedRecurrenceSupport (r : RecurrenceExtension) :
 r.before.raw.completedEvents.value<(after r).raw.completedEvents.value := Nat.lt_succ_self _

theorem sameIntervalAndConditions (r : RecurrenceExtension) :
 (after r).raw.recurrenceIntervals=r.before.raw.recurrenceIntervals ∧
 (after r).conditions=r.before.conditions := ⟨rfl,rfl⟩

theorem increasedRateCrossProducts (r : RecurrenceExtension) :
 r.before.raw.completedEvents.value*(after r).raw.recurrenceIntervals.value<
 (after r).raw.completedEvents.value*r.before.raw.recurrenceIntervals.value :=
 Nat.mul_lt_mul_of_pos_right (Nat.lt_succ_self _) r.before.raw.recurrenceIntervals.positive

theorem exactIncreasedRateQuotient (r : RecurrenceExtension) :
 (r.before.raw.completedEvents.value+1)*(ReactionRate.rate (after r).raw).denominator=
 (ReactionRate.rate (after r).raw).numerator*r.before.raw.recurrenceIntervals.value :=
 ReactionRate.eventSuccessorQuotient _ _ _

def reversedRawStep (s : ReactionMechanism.Step) : ReactionMechanism.RawStep :=
 ⟨s.raw.identity,s.raw.outputState,s.raw.inputState⟩

theorem reversedStepAdmitted (s : ReactionMechanism.Step) :
 ReactionMechanism.admitStep (reversedRawStep s)=.ok (reversedRawStep s) := by
 have h := s.accepted
 unfold ReactionMechanism.admitStep at h
 cases a : SourceText.nonblank s.raw.identity <;>
  cases b : SourceText.nonblank s.raw.inputState <;>
  cases c : SourceText.nonblank s.raw.outputState <;>
  cases d : decide (s.raw.inputState=s.raw.outputState) <;>
  rw [a,b,c,d] at h <;> try cases h
 have different : s.raw.outputState≠s.raw.inputState := fun eq => (of_decide_eq_false d) eq.symm
 unfold ReactionMechanism.admitStep reversedRawStep
 change (if !SourceText.nonblank s.raw.identity || !SourceText.nonblank s.raw.outputState ||
  !SourceText.nonblank s.raw.inputState || decide (s.raw.outputState=s.raw.inputState) then _ else _)=_
 rw [a,c,b,decide_eq_false different]
 rfl

def reversedStep (s : ReactionMechanism.Step) : ReactionMechanism.Step :=
 ⟨reversedRawStep s,reversedStepAdmitted s⟩
def reverseSteps : List ReactionMechanism.Step → List ReactionMechanism.Step
 | [] => []
 | s::rest => reverseSteps rest++[reversedStep s]

theorem reversedTraversal {a b : String} {steps : List ReactionMechanism.Step}
 (path : ReactionMechanism.Chain a b steps) : ReactionMechanism.Chain b a (reverseSteps steps) := by
 induction path with
 | one s => exact .one (reversedStep s)
 | cons s tail adjacent ih =>
   exact ReactionMechanism.appendStep ih (reversedStep s) adjacent.symm

theorem reverseRetainsStepCount (steps : List ReactionMechanism.Step) : (reverseSteps steps).length=steps.length := by
 induction steps with
 | nil => rfl
 | cons s rest ih =>
   change (reverseSteps rest++[reversedStep s]).length=(s::rest).length
   rw [SFT.Foundation.CommonRefinement.appendLength,ih]
   rfl

theorem bothDirectionsShareCycle (c : Cycle) :
 ReactionMechanism.Chain c.raw.entering.label c.raw.entering.label c.steps ∧
 ReactionMechanism.Chain c.raw.entering.label c.raw.entering.label (reverseSteps c.steps) :=
 ⟨closedCarrierPath c,reversedTraversal (closedCarrierPath c)⟩

theorem composeCatalyticSegments {a b c : String} {left right : List ReactionMechanism.Step}
 (first : ReactionMechanism.Chain a b left) (second : ReactionMechanism.Chain b c right) :
 ReactionMechanism.Chain a c (left++right) := by
 induction first with
 | one s => exact .cons s second rfl
 | cons s tail adjacent ih => exact .cons s (ih second) adjacent

set_option genInjectivity false in
structure Alternative where
 cycle : Cycle
 initial : String
 terminal : String
 before : List ReactionMechanism.Step
 after : List ReactionMechanism.Step
 beforePath : ReactionMechanism.Chain initial cycle.raw.entering.label before
 afterPath : ReactionMechanism.Chain cycle.raw.entering.label terminal after

theorem Alternative.mk.inj {cycle : Cycle} {initial terminal : String} {before after : List SFT.Chemistry.ReactionMechanism.Step} {beforePath : SFT.Chemistry.ReactionMechanism.Chain initial (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle))) before} {afterPath : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle))) terminal after} {cycle_1 : Cycle} {initial_1 terminal_1 : String} {before_1 after_1 : List SFT.Chemistry.ReactionMechanism.Step} {beforePath_1 : SFT.Chemistry.ReactionMechanism.Chain initial_1 (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle_1))) before_1} {afterPath_1 : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle_1))) terminal_1 after_1} (h : Alternative.mk cycle initial terminal before after beforePath afterPath = Alternative.mk cycle_1 initial_1 terminal_1 before_1 after_1 beforePath_1 afterPath_1) :
    cycle = cycle_1 ∧ initial = initial_1 ∧ terminal = terminal_1 ∧ before = before_1 ∧ after = after_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Alternative.mk.inj_iff {cycle : Cycle} {initial terminal : String} {before after : List SFT.Chemistry.ReactionMechanism.Step} {beforePath : SFT.Chemistry.ReactionMechanism.Chain initial (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle))) before} {afterPath : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle))) terminal after} {cycle_1 : Cycle} {initial_1 terminal_1 : String} {before_1 after_1 : List SFT.Chemistry.ReactionMechanism.Step} {beforePath_1 : SFT.Chemistry.ReactionMechanism.Chain initial_1 (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle_1))) before_1} {afterPath_1 : SFT.Chemistry.ReactionMechanism.Chain (SFT.Physics.CapabilityValues.HeldLabel.label (Raw.entering (Cycle.raw cycle_1))) terminal_1 after_1} :
    Alternative.mk cycle initial terminal before after beforePath afterPath = Alternative.mk cycle_1 initial_1 terminal_1 before_1 after_1 beforePath_1 afterPath_1 ↔ cycle = cycle_1 ∧ initial = initial_1 ∧ terminal = terminal_1 ∧ before = before_1 ∧ after = after_1 := by
  constructor
  · exact Alternative.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def originalPath (a : Alternative) := a.before++a.after
def catalyticPath (a : Alternative) := a.before++(a.cycle.steps++a.after)

theorem originalEndpoints (a : Alternative) : ReactionMechanism.Chain a.initial a.terminal (originalPath a) :=
 composeCatalyticSegments a.beforePath a.afterPath

theorem catalyticEndpoints (a : Alternative) : ReactionMechanism.Chain a.initial a.terminal (catalyticPath a) :=
 composeCatalyticSegments a.beforePath (composeCatalyticSegments (closedCarrierPath a.cycle) a.afterPath)

theorem unchangedNetEndpoints (a : Alternative) :
 a.initial::ReactionMechanism.outputs (originalPath a)=ReactionMechanism.inputs (originalPath a)++[a.terminal] ∧
 a.initial::ReactionMechanism.outputs (catalyticPath a)=ReactionMechanism.inputs (catalyticPath a)++[a.terminal] :=
 ⟨ReactionMechanism.completeEndpointCancellation (originalEndpoints a),
  ReactionMechanism.completeEndpointCancellation (catalyticEndpoints a)⟩

set_option genInjectivity false in
structure Catalyst where
 alternative : Alternative
 recurrence : RecurrenceExtension
 sameCycle : recurrence.cycle=alternative.cycle

theorem Catalyst.mk.inj {alternative : Alternative} {recurrence : RecurrenceExtension} {sameCycle : RecurrenceExtension.cycle recurrence = Alternative.cycle alternative} {alternative_1 : Alternative} {recurrence_1 : RecurrenceExtension} {sameCycle_1 : RecurrenceExtension.cycle recurrence_1 = Alternative.cycle alternative_1} (h : Catalyst.mk alternative recurrence sameCycle = Catalyst.mk alternative_1 recurrence_1 sameCycle_1) :
    alternative = alternative_1 ∧ recurrence = recurrence_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Catalyst.mk.inj_iff {alternative : Alternative} {recurrence : RecurrenceExtension} {sameCycle : RecurrenceExtension.cycle recurrence = Alternative.cycle alternative} {alternative_1 : Alternative} {recurrence_1 : RecurrenceExtension} {sameCycle_1 : RecurrenceExtension.cycle recurrence_1 = Alternative.cycle alternative_1} :
    Catalyst.mk alternative recurrence sameCycle = Catalyst.mk alternative_1 recurrence_1 sameCycle_1 ↔ alternative = alternative_1 ∧ recurrence = recurrence_1 := by
  constructor
  · exact Catalyst.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


theorem catalystReturnAndIncreasedRate (c : Catalyst) :
 c.alternative.cycle.raw.entering=c.alternative.cycle.raw.leaving ∧
 c.recurrence.before.raw.completedEvents.value*(after c.recurrence).raw.recurrenceIntervals.value<
 (after c.recurrence).raw.completedEvents.value*c.recurrence.before.raw.recurrenceIntervals.value :=
 ⟨exactCarrierReturn _,increasedRateCrossProducts _⟩

def originalRaw : Raw := ⟨⟨"chemical-carrier","catalyst-one",rfl,rfl⟩,
 ⟨"chemical-carrier","catalyst-one",rfl,rfl⟩,⟨3,by decide⟩⟩
theorem originalAdmitted : admit originalRaw=.ok originalRaw := rfl
end SFT.Chemistry.CatalystCycle
