import SFT.Physics.MatterMixing
namespace SFT.Physics.NuclearBinding
open SFT.Foundation.ExactOperations SFT.Mathematics.FoldScalar

set_option genInjectivity false in
structure Composition (Support State Clock : Type) where
  bound : MatterHadrons.Joint
  separated : PositiveFraction
  releasedPositive : rightCross separated bound.whole.inertial < leftCross separated bound.whole.inertial
  limit : WaveSpeedRelation.SpatialRepeat Support State Clock
  destination : String
  sourceTrace : List SFT.Host.Canonical.Value

theorem Composition.mk.inj {Support State Clock : Type} {bound : SFT.Physics.MatterHadrons.Joint} {separated : SFT.Foundation.ExactOperations.PositiveFraction} {releasedPositive : SFT.Mathematics.FoldScalar.rightCross separated (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound)) < SFT.Mathematics.FoldScalar.leftCross separated (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound))} {limit : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {destination : String} {sourceTrace : List SFT.Host.Canonical.Value} {bound_1 : SFT.Physics.MatterHadrons.Joint} {separated_1 : SFT.Foundation.ExactOperations.PositiveFraction} {releasedPositive_1 : SFT.Mathematics.FoldScalar.rightCross separated_1 (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound_1)) < SFT.Mathematics.FoldScalar.leftCross separated_1 (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound_1))} {limit_1 : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {destination_1 : String} {sourceTrace_1 : List SFT.Host.Canonical.Value} (h : Composition.mk bound separated releasedPositive limit destination sourceTrace = Composition.mk bound_1 separated_1 releasedPositive_1 limit_1 destination_1 sourceTrace_1) :
    bound = bound_1 ∧ separated = separated_1 ∧ limit = limit_1 ∧ destination = destination_1 ∧ sourceTrace = sourceTrace_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Composition.mk.inj_iff {Support State Clock : Type} {bound : SFT.Physics.MatterHadrons.Joint} {separated : SFT.Foundation.ExactOperations.PositiveFraction} {releasedPositive : SFT.Mathematics.FoldScalar.rightCross separated (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound)) < SFT.Mathematics.FoldScalar.leftCross separated (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound))} {limit : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {destination : String} {sourceTrace : List SFT.Host.Canonical.Value} {bound_1 : SFT.Physics.MatterHadrons.Joint} {separated_1 : SFT.Foundation.ExactOperations.PositiveFraction} {releasedPositive_1 : SFT.Mathematics.FoldScalar.rightCross separated_1 (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound_1)) < SFT.Mathematics.FoldScalar.leftCross separated_1 (SFT.Physics.MatterAntiparticle.Constituent.inertial (SFT.Physics.MatterHadrons.Joint.whole bound_1))} {limit_1 : SFT.Physics.WaveSpeedRelation.SpatialRepeat Support State Clock} {destination_1 : String} {sourceTrace_1 : List SFT.Host.Canonical.Value} :
    Composition.mk bound separated releasedPositive limit destination sourceTrace = Composition.mk bound_1 separated_1 releasedPositive_1 limit_1 destination_1 sourceTrace_1 ↔ bound = bound_1 ∧ separated = separated_1 ∧ limit = limit_1 ∧ destination = destination_1 ∧ sourceTrace = sourceTrace_1 := by
  constructor
  · exact Composition.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


variable {Support State Clock : Type}

def reduction (c : Composition Support State Clock) := leftRemainder c.separated c.bound.whole.inertial c.releasedPositive

def conversion (c : Composition Support State Clock) : MatterMassEnergy.Conversion Support State Clock :=
  ⟨c.bound.whole.word,reduction c,c.limit,c.sourceTrace⟩

def releasedEnergy (c : Composition Support State Clock) := MatterMassEnergy.value (conversion c)

def releasedRecord (c : Composition Support State Clock) := (c.destination,releasedEnergy c,c.sourceTrace)

theorem exactPositiveReduction (c : Composition Support State Clock) :
    (leftCross c.separated c.bound.whole.inertial - rightCross c.separated c.bound.whole.inertial) * (reduction c).denominator =
      (reduction c).numerator * denominator c.separated c.bound.whole.inertial :=
  leftRemainderExact _ _ _

theorem completeMassBalance (c : Composition Support State Clock) :
    leftCross c.separated c.bound.whole.inertial * (reduction c).denominator =
      (reduction c).numerator * denominator c.separated c.bound.whole.inertial +
        rightCross c.separated c.bound.whole.inertial * (reduction c).denominator := by
  exact (leftRemainderReconstructs c.separated c.bound.whole.inertial c.releasedPositive).symm.trans (Nat.add_comm _ _)

theorem reductionStrictlyPositive (c : Composition Support State Clock) : 0 < (reduction c).numerator := (reduction c).positive

theorem uniqueReduction (c : Composition Support State Clock) (candidate : PositiveFraction)
    (exactValue : (leftCross c.separated c.bound.whole.inertial - rightCross c.separated c.bound.whole.inertial) * candidate.denominator =
      candidate.numerator * denominator c.separated c.bound.whole.inertial) : candidate = reduction c := by
  have hn := SFT.Foundation.ExactCast.subtractPositive _ _ c.releasedPositive
  have hd := denominatorPositive c.separated c.bound.whole.inertial
  exact (FieldGeometricDilution.positiveNormalizationRepresents _ _ hn hd candidate exactValue).symm.trans
    (FieldGeometricDilution.positiveNormalizationRepresents _ _ hn hd (reduction c) (exactPositiveReduction c))

theorem exactReleasedEnergy (c : Composition Support State Clock) :
    ((reduction c).numerator * ((WaveSpeedRelation.speed c.limit).numerator * (WaveSpeedRelation.speed c.limit).numerator)) *
      (releasedEnergy c).denominator = (releasedEnergy c).numerator *
    ((reduction c).denominator * ((WaveSpeedRelation.speed c.limit).denominator * (WaveSpeedRelation.speed c.limit).denominator)) :=
  MatterMassEnergy.exactMassSpeedSquare (conversion c)

theorem releaseDestinationAndTraceRetained (c : Composition Support State Clock) :
    (releasedRecord c).1 = c.destination ∧ (releasedRecord c).2.2 = c.sourceTrace := ⟨rfl,rfl⟩

theorem boundRecurrenceRetained (c : Composition Support State Clock) :
    SFT.QuantumComputation.ReversibleModel.phaseAction c.bound.whole.word.state c.bound.returnTrace = .ok c.bound.whole.word.state :=
  MatterHadrons.jointRecurrenceRetained c.bound
end SFT.Physics.NuclearBinding
