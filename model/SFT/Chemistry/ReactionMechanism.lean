import SFT.Chemistry.ReactionIdentity
namespace SFT.Chemistry.ReactionMechanism
set_option genInjectivity false in
structure RawStep where
 identity : String
 inputState : String
 outputState : String

theorem RawStep.mk.inj {x0 x1 x2 y0 y1 y2} (h : RawStep.mk x0 x1 x2 = RawStep.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem RawStep.mk.inj_iff {x0 x1 x2 y0 y1 y2} : RawStep.mk x0 x1 x2 = RawStep.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact RawStep.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def admitStep (s : RawStep) : Except String RawStep :=
 if !SourceText.nonblank s.identity || !SourceText.nonblank s.inputState || !SourceText.nonblank s.outputState ||
 decide (s.inputState=s.outputState) then
 .error "elementary step requires a named non-identity transition"
 else .ok s
set_option genInjectivity false in
structure Step where
 raw : RawStep
 accepted : admitStep raw=.ok raw

theorem Step.mk.inj {raw : RawStep} {accepted : admitStep raw = Except.ok raw} {raw_1 : RawStep} {accepted_1 : admitStep raw_1 = Except.ok raw_1} (h : Step.mk raw accepted = Step.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Step.mk.inj_iff {raw : RawStep} {accepted : admitStep raw = Except.ok raw} {raw_1 : RawStep} {accepted_1 : admitStep raw_1 = Except.ok raw_1} :
    Step.mk raw accepted = Step.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Step.mk.inj
  · rintro h0
    cases h0
    rfl


def composable : List Step → Bool
 | [] => true
 | [_] => true
 | a::b::rest => decide (a.raw.outputState=b.raw.inputState) && composable (b::rest)

set_option genInjectivity false in
structure Raw where
 overall : ReactionIdentity.Trace
 steps : List Step

theorem Raw.mk.inj {x0 x1 y0 y1} (h : Raw.mk x0 x1 = Raw.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Raw.mk.inj_iff {x0 x1 y0 y1} : Raw.mk x0 x1 = Raw.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Raw.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def admit (r : Raw) : Except String Raw :=
 if r.steps.isEmpty then .error "mechanism requires at least one elementary step"
 else if !composable r.steps then .error "mechanism steps do not compose"
 else .ok r

set_option genInjectivity false in
structure Mechanism where
 raw : Raw
 accepted : admit raw=.ok raw

theorem Mechanism.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} (h : Mechanism.mk raw accepted = Mechanism.mk raw_1 accepted_1) :
    raw = raw_1 := by
  cases h
  exact rfl

theorem Mechanism.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} :
    Mechanism.mk raw accepted = Mechanism.mk raw_1 accepted_1 ↔ raw = raw_1 := by
  constructor
  · exact Mechanism.mk.inj
  · rintro h0
    cases h0
    rfl


inductive Chain : String → String → List Step → Prop where
 | one (s : Step) : Chain s.raw.inputState s.raw.outputState [s]
 | cons {b c : String} {rows : List Step} (s : Step) (tail : Chain b c rows)
   (adjacent : s.raw.outputState=b) : Chain s.raw.inputState c (s::rows)

theorem appendStep {a b : String} {rows : List Step} (chain : Chain a b rows)
 (next : Step) (adjacent : b=next.raw.inputState) :
 Chain a next.raw.outputState (rows++[next]) := by
 induction chain with
 | one s => exact .cons s (.one next) adjacent
 | cons s tail held ih => exact .cons s (ih adjacent) held

def inputs (rows : List Step) := rows.map fun s => s.raw.inputState
def outputs (rows : List Step) := rows.map fun s => s.raw.outputState

theorem completeEndpointCancellation {a b : String} {rows : List Step}
 (chain : Chain a b rows) : a::outputs rows = inputs rows++[b] := by
 induction chain with
 | one s => rfl
 | cons s tail adjacent ih =>
   change s.raw.inputState::s.raw.outputState::_ = s.raw.inputState::_
   rw [adjacent]
   exact congrArg (List.cons s.raw.inputState) ih

theorem chainFromComposable (first : Step) (rest : List Step)
 (passed : composable (first::rest)=true) : ∃ last, Chain first.raw.inputState last (first::rest) := by
 induction rest generalizing first with
 | nil => exact ⟨first.raw.outputState,.one first⟩
 | cons next rest ih =>
   change (decide (first.raw.outputState=next.raw.inputState) && composable (next::rest))=true at passed
   cases edge : decide (first.raw.outputState=next.raw.inputState) <;>
    cases tail : composable (next::rest) <;> rw [edge,tail] at passed
   · cases passed
   · cases passed
   · cases passed
   · obtain ⟨last,path⟩ := ih next tail
     exact ⟨last,.cons first path (of_decide_eq_true edge)⟩

theorem acceptedHasCompleteChain (m : Mechanism) : ∃ first last, Chain first last m.raw.steps := by
 have accepted := m.accepted
 cases rows : m.raw.steps with
 | nil => unfold admit at accepted; rw [rows] at accepted; cases accepted
 | cons first rest =>
   have passed : composable (first::rest)=true := by
    cases h : composable (first::rest)
    · unfold admit at accepted; rw [rows,h] at accepted; cases accepted
    · rfl
   obtain ⟨last,chain⟩ := chainFromComposable first rest passed
   exact ⟨first.raw.inputState,last,chain⟩

theorem priorStepRetained (rows : List Step) (next old : Step) (held : old∈rows) :
 old∈rows++[next] := SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

set_option genInjectivity false in
structure BoundStep where
 step : Step
 reaction : ReactionIdentity.Reaction

theorem BoundStep.mk.inj {x0 x1 y0 y1} (h : BoundStep.mk x0 x1 = BoundStep.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem BoundStep.mk.inj_iff {x0 x1 y0 y1} : BoundStep.mk x0 x1 = BoundStep.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact BoundStep.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


-- All elementary source reactions retain their complete occurrence records.
def chemicalFlows (steps : List BoundStep) := ReactionIdentity.flows (steps.flatMap fun s => s.reaction.placements)

theorem eachStepConserves (s : BoundStep) (test : ReactionIdentity.HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionIdentity.flows s.reaction.placements)=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionIdentity.flows s.reaction.placements) :=
 ReactionIdentity.noCarrierLoss _ _

theorem wholeMechanismConserves (steps : List BoundStep) (test : ReactionIdentity.HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (chemicalFlows steps)=
 SFT.Physics.MatterConservedLabels.outputCount test (chemicalFlows steps) := ReactionIdentity.noCarrierLoss _ _

theorem chainCarrierConservation {a b : String} {rows : List Step} (chain : Chain a b rows)
 (carriers : String → List ReactionIdentity.HeldLabel)
 (closed : ∀ row ∈ rows, carriers row.raw.inputState=carriers row.raw.outputState) : carriers a=carriers b := by
 induction chain with
 | one s => exact closed s (.head _)
 | cons s tail adjacent ih =>
   have first := closed s (.head _)
   rw [adjacent] at first
   exact first.trans (ih (fun row held => closed row (.tail s held)))

theorem boundCarrierSteps (steps : List BoundStep) (carriers : String → List ReactionIdentity.HeldLabel)
 (binding : ∀ row ∈ steps, row.reaction.trace.raw.conservedCarriers=carriers row.step.raw.inputState ∧
 row.reaction.trace.raw.conservedCarriers=carriers row.step.raw.outputState)
 (step : Step) (held : step∈steps.map BoundStep.step) : carriers step.raw.inputState=carriers step.raw.outputState := by
 induction steps with
 | nil => cases held
 | cons row rest ih =>
   cases held with
   | head => exact (binding row (.head _)).1.symm.trans (binding row (.head _)).2
   | tail _ later => exact ih (fun r h => binding r (.tail row h)) later

set_option genInjectivity false in
structure BoundMechanism where
 mechanism : Mechanism
 steps : List BoundStep
 stepBinding : steps.map BoundStep.step=mechanism.raw.steps
 firstState : String
 finalState : String
 chain : Chain firstState finalState mechanism.raw.steps
 overall : ReactionIdentity.Reaction
 overallBinding : overall.trace=mechanism.raw.overall
 organization : String → List String
 inputBinding : ∀ row ∈ steps, row.reaction.trace.raw.reactants=organization row.step.raw.inputState
 outputBinding : ∀ row ∈ steps, row.reaction.trace.raw.products=organization row.step.raw.outputState
 overallInput : overall.trace.raw.reactants=organization firstState
 overallOutput : overall.trace.raw.products=organization finalState
 carriers : String → List ReactionIdentity.HeldLabel
 carrierBinding : ∀ row ∈ steps, row.reaction.trace.raw.conservedCarriers=carriers row.step.raw.inputState ∧
  row.reaction.trace.raw.conservedCarriers=carriers row.step.raw.outputState
 overallCarriers : overall.trace.raw.conservedCarriers=carriers firstState

theorem BoundMechanism.mk.inj {mechanism : Mechanism} {steps : List BoundStep} {stepBinding : List.map BoundStep.step steps = Raw.steps (Mechanism.raw mechanism)} {firstState finalState : String} {chain : Chain firstState finalState (Raw.steps (Mechanism.raw mechanism))} {overall : SFT.Chemistry.ReactionIdentity.Reaction} {overallBinding : SFT.Chemistry.ReactionIdentity.Reaction.trace overall = Raw.overall (Mechanism.raw mechanism)} {organization : String → List String} {inputBinding : ∀ (row : BoundStep), row ∈ steps → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization (RawStep.inputState (Step.raw (BoundStep.step row)))} {outputBinding : ∀ (row : BoundStep), row ∈ steps → SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallInput : SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall)) = organization firstState} {overallOutput : SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall)) = organization finalState} {carriers : String → List SFT.Chemistry.ReactionIdentity.HeldLabel} {carrierBinding : ∀ (row : BoundStep), row ∈ steps → SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers (RawStep.inputState (Step.raw (BoundStep.step row))) ∧ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallCarriers : SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall)) = carriers firstState} {mechanism_1 : Mechanism} {steps_1 : List BoundStep} {stepBinding_1 : List.map BoundStep.step steps_1 = Raw.steps (Mechanism.raw mechanism_1)} {firstState_1 finalState_1 : String} {chain_1 : Chain firstState_1 finalState_1 (Raw.steps (Mechanism.raw mechanism_1))} {overall_1 : SFT.Chemistry.ReactionIdentity.Reaction} {overallBinding_1 : SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1 = Raw.overall (Mechanism.raw mechanism_1)} {organization_1 : String → List String} {inputBinding_1 : ∀ (row : BoundStep), row ∈ steps_1 → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization_1 (RawStep.inputState (Step.raw (BoundStep.step row)))} {outputBinding_1 : ∀ (row : BoundStep), row ∈ steps_1 → SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization_1 (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallInput_1 : SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1)) = organization_1 firstState_1} {overallOutput_1 : SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1)) = organization_1 finalState_1} {carriers_1 : String → List SFT.Chemistry.ReactionIdentity.HeldLabel} {carrierBinding_1 : ∀ (row : BoundStep), row ∈ steps_1 → SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers_1 (RawStep.inputState (Step.raw (BoundStep.step row))) ∧ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers_1 (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallCarriers_1 : SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1)) = carriers_1 firstState_1} (h : BoundMechanism.mk mechanism steps stepBinding firstState finalState chain overall overallBinding organization inputBinding outputBinding overallInput overallOutput carriers carrierBinding overallCarriers = BoundMechanism.mk mechanism_1 steps_1 stepBinding_1 firstState_1 finalState_1 chain_1 overall_1 overallBinding_1 organization_1 inputBinding_1 outputBinding_1 overallInput_1 overallOutput_1 carriers_1 carrierBinding_1 overallCarriers_1) :
    mechanism = mechanism_1 ∧ steps = steps_1 ∧ firstState = firstState_1 ∧ finalState = finalState_1 ∧ overall = overall_1 ∧ organization = organization_1 ∧ carriers = carriers_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem BoundMechanism.mk.inj_iff {mechanism : Mechanism} {steps : List BoundStep} {stepBinding : List.map BoundStep.step steps = Raw.steps (Mechanism.raw mechanism)} {firstState finalState : String} {chain : Chain firstState finalState (Raw.steps (Mechanism.raw mechanism))} {overall : SFT.Chemistry.ReactionIdentity.Reaction} {overallBinding : SFT.Chemistry.ReactionIdentity.Reaction.trace overall = Raw.overall (Mechanism.raw mechanism)} {organization : String → List String} {inputBinding : ∀ (row : BoundStep), row ∈ steps → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization (RawStep.inputState (Step.raw (BoundStep.step row)))} {outputBinding : ∀ (row : BoundStep), row ∈ steps → SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallInput : SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall)) = organization firstState} {overallOutput : SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall)) = organization finalState} {carriers : String → List SFT.Chemistry.ReactionIdentity.HeldLabel} {carrierBinding : ∀ (row : BoundStep), row ∈ steps → SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers (RawStep.inputState (Step.raw (BoundStep.step row))) ∧ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallCarriers : SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall)) = carriers firstState} {mechanism_1 : Mechanism} {steps_1 : List BoundStep} {stepBinding_1 : List.map BoundStep.step steps_1 = Raw.steps (Mechanism.raw mechanism_1)} {firstState_1 finalState_1 : String} {chain_1 : Chain firstState_1 finalState_1 (Raw.steps (Mechanism.raw mechanism_1))} {overall_1 : SFT.Chemistry.ReactionIdentity.Reaction} {overallBinding_1 : SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1 = Raw.overall (Mechanism.raw mechanism_1)} {organization_1 : String → List String} {inputBinding_1 : ∀ (row : BoundStep), row ∈ steps_1 → SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization_1 (RawStep.inputState (Step.raw (BoundStep.step row)))} {outputBinding_1 : ∀ (row : BoundStep), row ∈ steps_1 → SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = organization_1 (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallInput_1 : SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1)) = organization_1 firstState_1} {overallOutput_1 : SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1)) = organization_1 finalState_1} {carriers_1 : String → List SFT.Chemistry.ReactionIdentity.HeldLabel} {carrierBinding_1 : ∀ (row : BoundStep), row ∈ steps_1 → SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers_1 (RawStep.inputState (Step.raw (BoundStep.step row))) ∧ SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (BoundStep.reaction row))) = carriers_1 (RawStep.outputState (Step.raw (BoundStep.step row)))} {overallCarriers_1 : SFT.Chemistry.ReactionIdentity.Raw.conservedCarriers (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace overall_1)) = carriers_1 firstState_1} :
    BoundMechanism.mk mechanism steps stepBinding firstState finalState chain overall overallBinding organization inputBinding outputBinding overallInput overallOutput carriers carrierBinding overallCarriers = BoundMechanism.mk mechanism_1 steps_1 stepBinding_1 firstState_1 finalState_1 chain_1 overall_1 overallBinding_1 organization_1 inputBinding_1 outputBinding_1 overallInput_1 overallOutput_1 carriers_1 carrierBinding_1 overallCarriers_1 ↔ mechanism = mechanism_1 ∧ steps = steps_1 ∧ firstState = firstState_1 ∧ finalState = finalState_1 ∧ overall = overall_1 ∧ organization = organization_1 ∧ carriers = carriers_1 := by
  constructor
  · exact BoundMechanism.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


theorem completeOverallRetained (m : BoundMechanism) : m.overall.trace=m.mechanism.raw.overall := m.overallBinding

theorem internalStatesCancel (m : BoundMechanism) :
 m.firstState::outputs m.mechanism.raw.steps=inputs m.mechanism.raw.steps++[m.finalState] :=
 completeEndpointCancellation m.chain

theorem sameOverallEndpoints (m : BoundMechanism) :
 m.mechanism.raw.overall.raw.reactants=m.organization m.firstState ∧
 m.mechanism.raw.overall.raw.products=m.organization m.finalState := by
 rw [← m.overallBinding]; exact ⟨m.overallInput,m.overallOutput⟩

theorem completeEndpointCarriers (m : BoundMechanism) :
 m.overall.trace.raw.conservedCarriers=m.carriers m.finalState := by
 apply m.overallCarriers.trans
 apply chainCarrierConservation m.chain m.carriers
 intro row held
 rw [← m.stepBinding] at held
 exact boundCarrierSteps m.steps m.carriers m.carrierBinding row held

def retainedStepHistory (steps : List BoundStep) := steps.map fun s => (s.step,s.reaction.trace)
theorem completeStepWord (steps : List BoundStep) : (retainedStepHistory steps).map Prod.fst=steps.map BoundStep.step := by
 induction steps with
 | nil => rfl
 | cons s rest ih => exact congrArg (List.cons s.step) ih

theorem sourceSuccessor (steps : List BoundStep) (next : BoundStep) :
 retainedStepHistory (steps++[next])=retainedStepHistory steps++[(next.step,next.reaction.trace)] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _
end SFT.Chemistry.ReactionMechanism
