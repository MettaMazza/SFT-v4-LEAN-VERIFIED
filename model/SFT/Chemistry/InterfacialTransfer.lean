import SFT.Chemistry.SurfaceAdsorption
namespace SFT.Chemistry.InterfacialTransfer
abbrev HeldLabel := SFT.Physics.CapabilityValues.HeldLabel
abbrev PositiveCount := SFT.Physics.CapabilityValues.PositiveCount
abbrev Raw := SurfaceAdsorption.Raw
abbrev admit := SurfaceAdsorption.admit
abbrev State := SurfaceAdsorption.State
inductive Orientation where
 | firstToSecond | secondToFirst
 deriving DecidableEq
set_option genInjectivity false in
structure Context where
 boundary : SurfaceAdsorption.Boundary
 orientation : Orientation
 species : HeldLabel
 area : PositiveCount
 areaSupport : List HeldLabel
 completeArea : areaSupport.length=area.value
 interval : PositiveCount
 intervalSupport : List HeldLabel
 completeInterval : intervalSupport.length=interval.value
 sourceRecord : SFT.Host.Canonical.Value

theorem Context.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Context.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Context.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ x7 = y7 ∧ HEq x8 y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, HEq.rfl, rfl, rfl, HEq.rfl, rfl⟩

theorem Context.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Context.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Context.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ x6 = y6 ∧ x7 = y7 ∧ HEq x8 y8 ∧ x9 = y9 := by
  constructor
  · exact Context.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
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
    rfl


def donor (c : Context) : HeldLabel := match c.orientation with
 | .firstToSecond => c.boundary.raw.firstPhase
 | .secondToFirst => c.boundary.raw.secondPhase

def receiver (c : Context) : HeldLabel := match c.orientation with
 | .firstToSecond => c.boundary.raw.secondPhase
 | .secondToFirst => c.boundary.raw.firstPhase

theorem distinctPhases (c : Context) : donor c≠receiver c := by
 unfold donor receiver
 cases h : c.orientation with
 | firstToSecond => exact SurfaceAdsorption.phaseIdentitiesDiffer c.boundary
 | secondToFirst => exact fun same => SurfaceAdsorption.phaseIdentitiesDiffer c.boundary same.symm

set_option genInjectivity false in
structure Crossing (c : Context) where
 carrier : HeldLabel
 sameSpecies : carrier=c.species
 donorBefore : List HeldLabel
 donorAfter : List HeldLabel
 receiverBefore : List HeldLabel
 receiverAfter : List HeldLabel
 interfaceRecord : SFT.Host.Canonical.Value

theorem Crossing.mk.inj {c : Context} {carrier : HeldLabel} {sameSpecies : carrier = Context.species c} {donorBefore donorAfter receiverBefore receiverAfter : List HeldLabel} {interfaceRecord : SFT.Host.Canonical.Value} {carrier_1 : HeldLabel} {sameSpecies_1 : carrier_1 = Context.species c} {donorBefore_1 donorAfter_1 receiverBefore_1 receiverAfter_1 : List HeldLabel} {interfaceRecord_1 : SFT.Host.Canonical.Value} (h : Crossing.mk carrier sameSpecies donorBefore donorAfter receiverBefore receiverAfter interfaceRecord = Crossing.mk carrier_1 sameSpecies_1 donorBefore_1 donorAfter_1 receiverBefore_1 receiverAfter_1 interfaceRecord_1) :
    carrier = carrier_1 ∧ donorBefore = donorBefore_1 ∧ donorAfter = donorAfter_1 ∧ receiverBefore = receiverBefore_1 ∧ receiverAfter = receiverAfter_1 ∧ interfaceRecord = interfaceRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Crossing.mk.inj_iff {c : Context} {carrier : HeldLabel} {sameSpecies : carrier = Context.species c} {donorBefore donorAfter receiverBefore receiverAfter : List HeldLabel} {interfaceRecord : SFT.Host.Canonical.Value} {carrier_1 : HeldLabel} {sameSpecies_1 : carrier_1 = Context.species c} {donorBefore_1 donorAfter_1 receiverBefore_1 receiverAfter_1 : List HeldLabel} {interfaceRecord_1 : SFT.Host.Canonical.Value} :
    Crossing.mk carrier sameSpecies donorBefore donorAfter receiverBefore receiverAfter interfaceRecord = Crossing.mk carrier_1 sameSpecies_1 donorBefore_1 donorAfter_1 receiverBefore_1 receiverAfter_1 interfaceRecord_1 ↔ carrier = carrier_1 ∧ donorBefore = donorBefore_1 ∧ donorAfter = donorAfter_1 ∧ receiverBefore = receiverBefore_1 ∧ receiverAfter = receiverAfter_1 ∧ interfaceRecord = interfaceRecord_1 := by
  constructor
  · exact Crossing.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def before {c : Context} (e : Crossing c) : State := match c.orientation with
 | .firstToSecond => ⟨e.donorBefore++e.carrier::e.donorAfter,e.receiverBefore++e.receiverAfter⟩
 | .secondToFirst => ⟨e.receiverBefore++e.receiverAfter,e.donorBefore++e.carrier::e.donorAfter⟩

def after {c : Context} (e : Crossing c) : State := match c.orientation with
 | .firstToSecond => ⟨e.donorBefore++e.donorAfter,e.receiverBefore++e.carrier::e.receiverAfter⟩
 | .secondToFirst => ⟨e.receiverBefore++e.carrier::e.receiverAfter,e.donorBefore++e.donorAfter⟩

def change {c : Context} (e : Crossing c) : SurfaceAdsorption.Change (before e) (after e) := by
 unfold before after
 cases h : c.orientation with
 | firstToSecond => exact .departureAt e.donorBefore e.donorAfter e.receiverBefore e.receiverAfter e.carrier
 | secondToFirst => exact .arrivalAt e.receiverBefore e.receiverAfter e.donorBefore e.donorAfter e.carrier

theorem everyCrossingBalanced {c : Context} (e : Crossing c) (test : HeldLabel → Bool) :
 SurfaceAdsorption.total test (before e)=SurfaceAdsorption.total test (after e) :=
 SurfaceAdsorption.changeConserves (change e) test

def departureWord {c : Context} (e : Crossing c) := [e.carrier]
def arrivalWord {c : Context} (e : Crossing c) := [e.carrier]

theorem exactDepartureArrivalPair {c : Context} (e : Crossing c) : departureWord e=arrivalWord e := rfl

theorem sameSpeciesCrosses {c : Context} (e : Crossing c) : departureWord e=[c.species] ∧ arrivalWord e=[c.species] := by
 exact ⟨congrArg (fun x => [x]) e.sameSpecies,congrArg (fun x => [x]) e.sameSpecies⟩

def history {c : Context} (events : List (Crossing c)) := events.map fun e =>
 (donor c,before e,e.carrier,e.interfaceRecord,after e,receiver c)

inductive Run (c : Context) : State → State → List (Crossing c) → Prop where
 | empty (s : State) : Run c s s []
 | step (e : Crossing c) (final : State) (rest : List (Crossing c))
   (tail : Run c (after e) final rest) : Run c (before e) final (e::rest)

theorem fullRunBalanced {c : Context} {initial final : State} {events : List (Crossing c)}
 (run : Run c initial final events) (test : HeldLabel → Bool) :
 SurfaceAdsorption.total test initial=SurfaceAdsorption.total test final := by
 induction run with
 | empty => rfl
 | step e final rest tail ih => exact (everyCrossingBalanced e test).trans ih

theorem oneCrossingBase {c : Context} (e : Crossing c) : Run c (before e) (after e) [e] :=
 .step e (after e) [] (.empty (after e))

theorem composeRuns {c : Context} {initial middle final : State} {left right : List (Crossing c)}
 (first : Run c initial middle left) (second : Run c middle final right) : Run c initial final (left++right) := by
 induction first with
 | empty => exact second
 | step e final rest tail ih => exact .step e _ _ (ih second)

theorem appendCrossing {c : Context} {initial : State} {events : List (Crossing c)}
 (e : Crossing c) (prior : Run c initial (before e) events) : Run c initial (after e) (events++[e]) :=
 composeRuns prior (oneCrossingBase e)

def eventCount {c : Context} (first : Crossing c) (rest : List (Crossing c)) : PositiveCount :=
 ⟨(first::rest).length,Nat.zero_lt_succ _⟩

def rate {c : Context} (first : Crossing c) (rest : List (Crossing c)) :=
 SFT.Mathematics.ExactRatioRelations.ratio (eventCount first rest).value c.interval.value
 (eventCount first rest).positive c.interval.positive

def flux {c : Context} (first : Crossing c) (rest : List (Crossing c)) :=
 SFT.Mathematics.ExactRatioRelations.ratio (eventCount first rest).value (c.area.value*c.interval.value)
 (eventCount first rest).positive (Nat.mul_pos c.area.positive c.interval.positive)

theorem exactRate {c : Context} (first : Crossing c) (rest : List (Crossing c)) :
 (first::rest).length*(rate first rest).denominator=(rate first rest).numerator*c.interval.value :=
 SFT.Mathematics.ExactRatioRelations.ratioValue _ _ _ _

theorem exactFlux {c : Context} (first : Crossing c) (rest : List (Crossing c)) :
 (first::rest).length*(flux first rest).denominator=(flux first rest).numerator*(c.area.value*c.interval.value) :=
 SFT.Mathematics.ExactRatioRelations.ratioValue _ _ _ _

set_option genInjectivity false in
structure Observation where
 context : Context
 first : Crossing context
 rest : List (Crossing context)
 initial : State
 final : State
 completeRun : Run context initial final (first::rest)
 sourceCount : context.boundary.raw.carriers.value=(first::rest).length

theorem Observation.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Observation.mk x0 x1 x2 x3 x4 x5 x6 = Observation.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ HEq x1 y1 ∧ HEq x2 y2 ∧ x3 = y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ HEq x6 y6 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl, rfl, rfl, HEq.rfl, HEq.rfl⟩

theorem Observation.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Observation.mk x0 x1 x2 x3 x4 x5 x6 = Observation.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ HEq x1 y1 ∧ HEq x2 y2 ∧ x3 = y3 ∧ x4 = y4 ∧ HEq x5 y5 ∧ HEq x6 y6 := by
  constructor
  · exact Observation.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


theorem originalCountIsCrossings (o : Observation) :
 o.context.boundary.raw.carriers.value=(eventCount o.first o.rest).value := o.sourceCount

theorem completeObservationBalanced (o : Observation) (test : HeldLabel → Bool) :
 SurfaceAdsorption.total test o.initial=SurfaceAdsorption.total test o.final := fullRunBalanced o.completeRun test

theorem eventSuccessorCount {c : Context} (first : Crossing c) (rest : List (Crossing c)) (fresh : Crossing c) :
 (first::(rest++[fresh])).length=(first::rest).length+1 := by
 change (rest++[fresh]).length+1=rest.length+1+1
 rw [SFT.Foundation.CommonRefinement.appendLength]
 rfl

theorem successorHistory {c : Context} (events : List (Crossing c)) (fresh : Crossing c) :
 history (events++[fresh])=history events++history [fresh] :=
 SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _

theorem successorExactRate {c : Context} (first : Crossing c) (rest : List (Crossing c)) (fresh : Crossing c) :
 ((first::rest).length+1)*(rate first (rest++[fresh])).denominator=
 (rate first (rest++[fresh])).numerator*c.interval.value := by
 rw [← eventSuccessorCount first rest fresh]
 exact exactRate _ _

def sourceTrace (o : Observation) :=
 (o.context.boundary.raw,o.context.orientation,o.context.species,o.context.areaSupport,
 o.context.intervalSupport,o.context.boundary.conditions,o.context.sourceRecord,history (o.first::o.rest))
end SFT.Chemistry.InterfacialTransfer
