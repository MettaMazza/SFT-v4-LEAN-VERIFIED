import SFT.Chemistry.ReactionRate
namespace SFT.Chemistry.KineticOrder
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
set_option genInjectivity false in
structure Raw where
 reactant : String
 dependencies : List HeldLabel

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
 if !SourceText.nonblank r.reactant ||
 !(r.dependencies.all fun d => SFT.Host.Text.equal d.family "kinetic-dependency") then
 .error "kinetic order requires one reactant and retained dependency occurrences"
 else .ok r

set_option genInjectivity false in
inductive Order where
 | empty
 | positive : PositiveCount → Order

theorem Order.positive.inj {a a_1 : PositiveCount} (h : Order.positive a = Order.positive a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem Order.positive.inj_iff {a a_1 : PositiveCount} :
    Order.positive a = Order.positive a_1 ↔ a = a_1 := by
  constructor
  · exact Order.positive.inj
  · rintro h0
    cases h0
    rfl


def order : List HeldLabel → Order
 | [] => .empty
 | first::rest => .positive ⟨rest.length+1,Nat.zero_lt_succ _⟩

theorem emptyExactly (rows : List HeldLabel) : order rows=.empty ↔ rows=[] := by
 constructor
 · intro h
   cases rows with
   | nil => rfl
   | cons first rest => cases h
 · intro h; rw [h]; rfl

theorem positiveExactly (first : HeldLabel) (rest : List HeldLabel) :
 order (first::rest)=.positive ⟨(first::rest).length,Nat.zero_lt_succ _⟩ := rfl

def record (r : Raw) := (r.reactant,r.dependencies,order r.dependencies)
theorem completeOccurrenceWord (r : Raw) : (record r).2.1=r.dependencies := rfl

def appendDependency (r : Raw) (fresh : HeldLabel) : Raw := {r with dependencies:=r.dependencies++[fresh]}
theorem appendRetainsCoordinate (r : Raw) (fresh : HeldLabel) :
 (appendDependency r fresh).reactant=r.reactant := rfl

theorem appendRetainsOccurrence (r : Raw) (fresh prior : HeldLabel) (held : prior∈r.dependencies) :
 prior∈(appendDependency r fresh).dependencies := SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

theorem appendMultiplicity (r : Raw) (fresh : HeldLabel) :
 (appendDependency r fresh).dependencies.length=r.dependencies.length+1 :=
 SFT.Foundation.CommonRefinement.appendLength _ _

theorem base (dependency : HeldLabel) : order [dependency]=.positive ⟨1,by decide⟩ := rfl

-- Raw labels are retained with repetitions: distinct occurrences are positions,
-- not a deduplicated set of label strings.
set_option genInjectivity false in
structure Intervention where
 reactant : String
 beforeAmount : PositiveCount
 afterAmount : PositiveCount
 changedCoordinate : beforeAmount.value≠afterAmount.value
 coordinate : HeldLabel
 coordinateName : coordinate.label=reactant
 priorCoordinates : List (HeldLabel × PositiveCount)
 laterCoordinates : List (HeldLabel × PositiveCount)
 beforeRate : ReactionRate.Observation
 afterRate : ReactionRate.Observation
 beforeAmounts : beforeRate.speciesAmounts=priorCoordinates++((coordinate,beforeAmount)::laterCoordinates)
 afterAmounts : afterRate.speciesAmounts=priorCoordinates++((coordinate,afterAmount)::laterCoordinates)
 sameReaction : beforeRate.reactionIdentity=afterRate.reactionIdentity
 sameBoundary : beforeRate.raw.observedBoundary=afterRate.raw.observedBoundary
 sameConditions : beforeRate.conditions=afterRate.conditions
 sourceTrace : SFT.Host.Canonical.Value

theorem Intervention.mk.inj {reactant : String} {beforeAmount afterAmount : PositiveCount} {changedCoordinate : SFT.Physics.CapabilityValues.PositiveCount.value beforeAmount ≠ SFT.Physics.CapabilityValues.PositiveCount.value afterAmount} {coordinate : HeldLabel} {coordinateName : SFT.Physics.CapabilityValues.HeldLabel.label coordinate = reactant} {priorCoordinates laterCoordinates : List (HeldLabel × PositiveCount)} {beforeRate afterRate : SFT.Chemistry.ReactionRate.Observation} {beforeAmounts : SFT.Chemistry.ReactionRate.Observation.speciesAmounts beforeRate = priorCoordinates ++ (coordinate, beforeAmount) :: laterCoordinates} {afterAmounts : SFT.Chemistry.ReactionRate.Observation.speciesAmounts afterRate = priorCoordinates ++ (coordinate, afterAmount) :: laterCoordinates} {sameReaction : SFT.Chemistry.ReactionRate.Observation.reactionIdentity beforeRate = SFT.Chemistry.ReactionRate.Observation.reactionIdentity afterRate} {sameBoundary : SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw beforeRate) = SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw afterRate)} {sameConditions : SFT.Chemistry.ReactionRate.Observation.conditions beforeRate = SFT.Chemistry.ReactionRate.Observation.conditions afterRate} {sourceTrace : SFT.Host.Canonical.Value} {reactant_1 : String} {beforeAmount_1 afterAmount_1 : PositiveCount} {changedCoordinate_1 : SFT.Physics.CapabilityValues.PositiveCount.value beforeAmount_1 ≠ SFT.Physics.CapabilityValues.PositiveCount.value afterAmount_1} {coordinate_1 : HeldLabel} {coordinateName_1 : SFT.Physics.CapabilityValues.HeldLabel.label coordinate_1 = reactant_1} {priorCoordinates_1 laterCoordinates_1 : List (HeldLabel × PositiveCount)} {beforeRate_1 afterRate_1 : SFT.Chemistry.ReactionRate.Observation} {beforeAmounts_1 : SFT.Chemistry.ReactionRate.Observation.speciesAmounts beforeRate_1 = priorCoordinates_1 ++ (coordinate_1, beforeAmount_1) :: laterCoordinates_1} {afterAmounts_1 : SFT.Chemistry.ReactionRate.Observation.speciesAmounts afterRate_1 = priorCoordinates_1 ++ (coordinate_1, afterAmount_1) :: laterCoordinates_1} {sameReaction_1 : SFT.Chemistry.ReactionRate.Observation.reactionIdentity beforeRate_1 = SFT.Chemistry.ReactionRate.Observation.reactionIdentity afterRate_1} {sameBoundary_1 : SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw beforeRate_1) = SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw afterRate_1)} {sameConditions_1 : SFT.Chemistry.ReactionRate.Observation.conditions beforeRate_1 = SFT.Chemistry.ReactionRate.Observation.conditions afterRate_1} {sourceTrace_1 : SFT.Host.Canonical.Value} (h : Intervention.mk reactant beforeAmount afterAmount changedCoordinate coordinate coordinateName priorCoordinates laterCoordinates beforeRate afterRate beforeAmounts afterAmounts sameReaction sameBoundary sameConditions sourceTrace = Intervention.mk reactant_1 beforeAmount_1 afterAmount_1 changedCoordinate_1 coordinate_1 coordinateName_1 priorCoordinates_1 laterCoordinates_1 beforeRate_1 afterRate_1 beforeAmounts_1 afterAmounts_1 sameReaction_1 sameBoundary_1 sameConditions_1 sourceTrace_1) :
    reactant = reactant_1 ∧ beforeAmount = beforeAmount_1 ∧ afterAmount = afterAmount_1 ∧ coordinate = coordinate_1 ∧ priorCoordinates = priorCoordinates_1 ∧ laterCoordinates = laterCoordinates_1 ∧ beforeRate = beforeRate_1 ∧ afterRate = afterRate_1 ∧ sourceTrace = sourceTrace_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Intervention.mk.inj_iff {reactant : String} {beforeAmount afterAmount : PositiveCount} {changedCoordinate : SFT.Physics.CapabilityValues.PositiveCount.value beforeAmount ≠ SFT.Physics.CapabilityValues.PositiveCount.value afterAmount} {coordinate : HeldLabel} {coordinateName : SFT.Physics.CapabilityValues.HeldLabel.label coordinate = reactant} {priorCoordinates laterCoordinates : List (HeldLabel × PositiveCount)} {beforeRate afterRate : SFT.Chemistry.ReactionRate.Observation} {beforeAmounts : SFT.Chemistry.ReactionRate.Observation.speciesAmounts beforeRate = priorCoordinates ++ (coordinate, beforeAmount) :: laterCoordinates} {afterAmounts : SFT.Chemistry.ReactionRate.Observation.speciesAmounts afterRate = priorCoordinates ++ (coordinate, afterAmount) :: laterCoordinates} {sameReaction : SFT.Chemistry.ReactionRate.Observation.reactionIdentity beforeRate = SFT.Chemistry.ReactionRate.Observation.reactionIdentity afterRate} {sameBoundary : SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw beforeRate) = SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw afterRate)} {sameConditions : SFT.Chemistry.ReactionRate.Observation.conditions beforeRate = SFT.Chemistry.ReactionRate.Observation.conditions afterRate} {sourceTrace : SFT.Host.Canonical.Value} {reactant_1 : String} {beforeAmount_1 afterAmount_1 : PositiveCount} {changedCoordinate_1 : SFT.Physics.CapabilityValues.PositiveCount.value beforeAmount_1 ≠ SFT.Physics.CapabilityValues.PositiveCount.value afterAmount_1} {coordinate_1 : HeldLabel} {coordinateName_1 : SFT.Physics.CapabilityValues.HeldLabel.label coordinate_1 = reactant_1} {priorCoordinates_1 laterCoordinates_1 : List (HeldLabel × PositiveCount)} {beforeRate_1 afterRate_1 : SFT.Chemistry.ReactionRate.Observation} {beforeAmounts_1 : SFT.Chemistry.ReactionRate.Observation.speciesAmounts beforeRate_1 = priorCoordinates_1 ++ (coordinate_1, beforeAmount_1) :: laterCoordinates_1} {afterAmounts_1 : SFT.Chemistry.ReactionRate.Observation.speciesAmounts afterRate_1 = priorCoordinates_1 ++ (coordinate_1, afterAmount_1) :: laterCoordinates_1} {sameReaction_1 : SFT.Chemistry.ReactionRate.Observation.reactionIdentity beforeRate_1 = SFT.Chemistry.ReactionRate.Observation.reactionIdentity afterRate_1} {sameBoundary_1 : SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw beforeRate_1) = SFT.Chemistry.ReactionRate.Raw.observedBoundary (SFT.Chemistry.ReactionRate.Observation.raw afterRate_1)} {sameConditions_1 : SFT.Chemistry.ReactionRate.Observation.conditions beforeRate_1 = SFT.Chemistry.ReactionRate.Observation.conditions afterRate_1} {sourceTrace_1 : SFT.Host.Canonical.Value} :
    Intervention.mk reactant beforeAmount afterAmount changedCoordinate coordinate coordinateName priorCoordinates laterCoordinates beforeRate afterRate beforeAmounts afterAmounts sameReaction sameBoundary sameConditions sourceTrace = Intervention.mk reactant_1 beforeAmount_1 afterAmount_1 changedCoordinate_1 coordinate_1 coordinateName_1 priorCoordinates_1 laterCoordinates_1 beforeRate_1 afterRate_1 beforeAmounts_1 afterAmounts_1 sameReaction_1 sameBoundary_1 sameConditions_1 sourceTrace_1 ↔ reactant = reactant_1 ∧ beforeAmount = beforeAmount_1 ∧ afterAmount = afterAmount_1 ∧ coordinate = coordinate_1 ∧ priorCoordinates = priorCoordinates_1 ∧ laterCoordinates = laterCoordinates_1 ∧ beforeRate = beforeRate_1 ∧ afterRate = afterRate_1 ∧ sourceTrace = sourceTrace_1 := by
  constructor
  · exact Intervention.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    cases h7
    cases h8
    rfl


set_option genInjectivity false in
structure DependencyOccurrence where
 label : HeldLabel
 sourceIntervention : Intervention
 family : SFT.Host.Text.equal label.family "kinetic-dependency"=true

theorem DependencyOccurrence.mk.inj {label : HeldLabel} {sourceIntervention : Intervention} {family : SFT.Host.Text.equal (SFT.Physics.CapabilityValues.HeldLabel.family label) "kinetic-dependency" = Bool.true} {label_1 : HeldLabel} {sourceIntervention_1 : Intervention} {family_1 : SFT.Host.Text.equal (SFT.Physics.CapabilityValues.HeldLabel.family label_1) "kinetic-dependency" = Bool.true} (h : DependencyOccurrence.mk label sourceIntervention family = DependencyOccurrence.mk label_1 sourceIntervention_1 family_1) :
    label = label_1 ∧ sourceIntervention = sourceIntervention_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem DependencyOccurrence.mk.inj_iff {label : HeldLabel} {sourceIntervention : Intervention} {family : SFT.Host.Text.equal (SFT.Physics.CapabilityValues.HeldLabel.family label) "kinetic-dependency" = Bool.true} {label_1 : HeldLabel} {sourceIntervention_1 : Intervention} {family_1 : SFT.Host.Text.equal (SFT.Physics.CapabilityValues.HeldLabel.family label_1) "kinetic-dependency" = Bool.true} :
    DependencyOccurrence.mk label sourceIntervention family = DependencyOccurrence.mk label_1 sourceIntervention_1 family_1 ↔ label = label_1 ∧ sourceIntervention = sourceIntervention_1 := by
  constructor
  · exact DependencyOccurrence.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


set_option genInjectivity false in
structure Census where
 raw : Raw
 accepted : admit raw=.ok raw
 interventions : List Intervention
 conditions : SFT.Host.Canonical.Value
 reactionIdentity : HeldLabel
 contextBound : ∀ row∈interventions, row.beforeRate.conditions=conditions ∧
  row.beforeRate.reactionIdentity=reactionIdentity ∧ row.reactant=raw.reactant
 occurrences : List DependencyOccurrence
 completeOccurrences : occurrences.map DependencyOccurrence.label=raw.dependencies
 sourceHeld : ∀ d∈occurrences, d.sourceIntervention∈interventions
 coordinateBound : ∀ d∈occurrences, d.sourceIntervention.reactant=raw.reactant

theorem Census.mk.inj {raw : Raw} {accepted : admit raw = Except.ok raw} {interventions : List Intervention} {conditions : SFT.Host.Canonical.Value} {reactionIdentity : HeldLabel} {contextBound : ∀ (row : Intervention), row ∈ interventions → SFT.Chemistry.ReactionRate.Observation.conditions (Intervention.beforeRate row) = conditions ∧ SFT.Chemistry.ReactionRate.Observation.reactionIdentity (Intervention.beforeRate row) = reactionIdentity ∧ Intervention.reactant row = Raw.reactant raw} {occurrences : List DependencyOccurrence} {completeOccurrences : List.map DependencyOccurrence.label occurrences = Raw.dependencies raw} {sourceHeld : ∀ (d : DependencyOccurrence), d ∈ occurrences → DependencyOccurrence.sourceIntervention d ∈ interventions} {coordinateBound : ∀ (d : DependencyOccurrence), d ∈ occurrences → Intervention.reactant (DependencyOccurrence.sourceIntervention d) = Raw.reactant raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {interventions_1 : List Intervention} {conditions_1 : SFT.Host.Canonical.Value} {reactionIdentity_1 : HeldLabel} {contextBound_1 : ∀ (row : Intervention), row ∈ interventions_1 → SFT.Chemistry.ReactionRate.Observation.conditions (Intervention.beforeRate row) = conditions_1 ∧ SFT.Chemistry.ReactionRate.Observation.reactionIdentity (Intervention.beforeRate row) = reactionIdentity_1 ∧ Intervention.reactant row = Raw.reactant raw_1} {occurrences_1 : List DependencyOccurrence} {completeOccurrences_1 : List.map DependencyOccurrence.label occurrences_1 = Raw.dependencies raw_1} {sourceHeld_1 : ∀ (d : DependencyOccurrence), d ∈ occurrences_1 → DependencyOccurrence.sourceIntervention d ∈ interventions_1} {coordinateBound_1 : ∀ (d : DependencyOccurrence), d ∈ occurrences_1 → Intervention.reactant (DependencyOccurrence.sourceIntervention d) = Raw.reactant raw_1} (h : Census.mk raw accepted interventions conditions reactionIdentity contextBound occurrences completeOccurrences sourceHeld coordinateBound = Census.mk raw_1 accepted_1 interventions_1 conditions_1 reactionIdentity_1 contextBound_1 occurrences_1 completeOccurrences_1 sourceHeld_1 coordinateBound_1) :
    raw = raw_1 ∧ interventions = interventions_1 ∧ conditions = conditions_1 ∧ reactionIdentity = reactionIdentity_1 ∧ occurrences = occurrences_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Census.mk.inj_iff {raw : Raw} {accepted : admit raw = Except.ok raw} {interventions : List Intervention} {conditions : SFT.Host.Canonical.Value} {reactionIdentity : HeldLabel} {contextBound : ∀ (row : Intervention), row ∈ interventions → SFT.Chemistry.ReactionRate.Observation.conditions (Intervention.beforeRate row) = conditions ∧ SFT.Chemistry.ReactionRate.Observation.reactionIdentity (Intervention.beforeRate row) = reactionIdentity ∧ Intervention.reactant row = Raw.reactant raw} {occurrences : List DependencyOccurrence} {completeOccurrences : List.map DependencyOccurrence.label occurrences = Raw.dependencies raw} {sourceHeld : ∀ (d : DependencyOccurrence), d ∈ occurrences → DependencyOccurrence.sourceIntervention d ∈ interventions} {coordinateBound : ∀ (d : DependencyOccurrence), d ∈ occurrences → Intervention.reactant (DependencyOccurrence.sourceIntervention d) = Raw.reactant raw} {raw_1 : Raw} {accepted_1 : admit raw_1 = Except.ok raw_1} {interventions_1 : List Intervention} {conditions_1 : SFT.Host.Canonical.Value} {reactionIdentity_1 : HeldLabel} {contextBound_1 : ∀ (row : Intervention), row ∈ interventions_1 → SFT.Chemistry.ReactionRate.Observation.conditions (Intervention.beforeRate row) = conditions_1 ∧ SFT.Chemistry.ReactionRate.Observation.reactionIdentity (Intervention.beforeRate row) = reactionIdentity_1 ∧ Intervention.reactant row = Raw.reactant raw_1} {occurrences_1 : List DependencyOccurrence} {completeOccurrences_1 : List.map DependencyOccurrence.label occurrences_1 = Raw.dependencies raw_1} {sourceHeld_1 : ∀ (d : DependencyOccurrence), d ∈ occurrences_1 → DependencyOccurrence.sourceIntervention d ∈ interventions_1} {coordinateBound_1 : ∀ (d : DependencyOccurrence), d ∈ occurrences_1 → Intervention.reactant (DependencyOccurrence.sourceIntervention d) = Raw.reactant raw_1} :
    Census.mk raw accepted interventions conditions reactionIdentity contextBound occurrences completeOccurrences sourceHeld coordinateBound = Census.mk raw_1 accepted_1 interventions_1 conditions_1 reactionIdentity_1 contextBound_1 occurrences_1 completeOccurrences_1 sourceHeld_1 coordinateBound_1 ↔ raw = raw_1 ∧ interventions = interventions_1 ∧ conditions = conditions_1 ∧ reactionIdentity = reactionIdentity_1 ∧ occurrences = occurrences_1 := by
  constructor
  · exact Census.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


theorem noUnrecordedOccurrence (c : Census) (label : HeldLabel) (held : label∈c.raw.dependencies) :
 ∃ d∈c.occurrences, d.label=label ∧ d.sourceIntervention∈c.interventions := by
 rw [← c.completeOccurrences] at held
 obtain ⟨d,hd,eq⟩ := SFT.Foundation.Count.TraceDerivation.memMapPreimage _ _ _ held
 exact ⟨d,hd,eq,c.sourceHeld d hd⟩

theorem completeCensusMultiplicity (c : Census) : c.occurrences.length=c.raw.dependencies.length := by
 rw [← c.completeOccurrences]
 exact (SFT.Foundation.CommonRefinement.mapLength _ _).symm

def appendIndependentRow (c : Census) (row : Intervention)
 (context : row.beforeRate.conditions=c.conditions ∧ row.beforeRate.reactionIdentity=c.reactionIdentity ∧ row.reactant=c.raw.reactant) : Census where
 raw := c.raw
 accepted := c.accepted
 interventions := c.interventions++[row]
 conditions := c.conditions
 reactionIdentity := c.reactionIdentity
 contextBound := by
  intro r held
  cases SFT.Foundation.Count.TraceDerivation.memAppendCases r c.interventions [row] held with
  | inl h => exact c.contextBound r h
  | inr h => cases h with
    | head => exact context
    | tail _ h => cases h
 occurrences := c.occurrences
 completeOccurrences := c.completeOccurrences
 sourceHeld := fun d held => SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ (c.sourceHeld d held)
 coordinateBound := c.coordinateBound

theorem noNewOccurrenceNoOrderChange (c : Census) (row : Intervention)
 (context : row.beforeRate.conditions=c.conditions ∧ row.beforeRate.reactionIdentity=c.reactionIdentity ∧ row.reactant=c.raw.reactant) :
 order (appendIndependentRow c row context).raw.dependencies=order c.raw.dependencies := rfl

theorem priorInterventionRetained (c : Census) (row old : Intervention)
 (context : row.beforeRate.conditions=c.conditions ∧ row.beforeRate.reactionIdentity=c.reactionIdentity ∧ row.reactant=c.raw.reactant) (held : old∈c.interventions) :
 old∈(appendIndependentRow c row context).interventions := SFT.Foundation.Count.TraceDerivation.memAppendLeft _ _ _ held

def appendForcedOccurrence (c : Census) (fresh : DependencyOccurrence)
 (held : fresh.sourceIntervention∈c.interventions)
 (coordinate : fresh.sourceIntervention.reactant=c.raw.reactant)
 (accepted : admit (appendDependency c.raw fresh.label)=.ok (appendDependency c.raw fresh.label)) : Census where
 raw := appendDependency c.raw fresh.label
 accepted := accepted
 interventions := c.interventions
 conditions := c.conditions
 reactionIdentity := c.reactionIdentity
 contextBound := c.contextBound
 occurrences := c.occurrences++[fresh]
 completeOccurrences := by
  rw [SFT.Mathematics.ExactTraceArithmetic.mapAppend,c.completeOccurrences]
  rfl
 sourceHeld := by
  intro d hd
  cases SFT.Foundation.Count.TraceDerivation.memAppendCases d c.occurrences [fresh] hd with
  | inl h => exact c.sourceHeld d h
  | inr h => cases h with
    | head => exact held
    | tail _ h => cases h
 coordinateBound := by
  intro d hd
  cases SFT.Foundation.Count.TraceDerivation.memAppendCases d c.occurrences [fresh] hd with
  | inl h => exact c.coordinateBound d h
  | inr h => cases h with
    | head => exact coordinate
    | tail _ h => cases h

theorem forcedSuccessorMultiplicity (c : Census) (fresh : DependencyOccurrence)
 (held : fresh.sourceIntervention∈c.interventions)
 (coordinate : fresh.sourceIntervention.reactant=c.raw.reactant)
 (accepted : admit (appendDependency c.raw fresh.label)=.ok (appendDependency c.raw fresh.label)) :
 (appendForcedOccurrence c fresh held coordinate accepted).raw.dependencies.length=c.raw.dependencies.length+1 :=
 appendMultiplicity _ _
end SFT.Chemistry.KineticOrder
