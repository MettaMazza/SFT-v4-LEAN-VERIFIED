import SFT.Physics.ThermoMicroMacro
import SFT.Physics.MechanicalWorkEnergy
namespace SFT.Physics.ThermoTemperature
open SFT.InformationScience EntropyPartition EntropyLedger
open SFT.Mathematics.FoldScalar
open SFT.Foundation.ExactOperations

-- The complete macro-observation supplied by the preceding source entry.
set_option genInjectivity false in
structure Macrostate where
  support : List String
  observation : SFT.Mathematics.ProbabilityObservations.Observation
  partition : Partition
  computed : exactPartition support observation = .ok partition
  label : String
  members : List String
  present : (label,members) ∈ partition

theorem Macrostate.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Macrostate.mk x0 x1 x2 x3 x4 x5 x6 = Macrostate.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ x5 = y5 ∧ HEq x6 y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, rfl, rfl, HEq.rfl⟩

theorem Macrostate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Macrostate.mk x0 x1 x2 x3 x4 x5 x6 = Macrostate.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ x4 = y4 ∧ x5 = y5 ∧ HEq x6 y6 := by
  constructor
  · exact Macrostate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def multiplicity (s : Macrostate) : PositiveFraction :=
  normalizePositive s.members.length 1
    (membersPositive s.support s.observation s.partition s.computed (s.label,s.members) s.present)
    (Nat.zero_lt_succ 0)

-- values.py reciprocal_scalar and divide_scalar, with the exact source halt.
def reciprocalScalar : Scalar → Except String Scalar
  | .emptyOne => .error "division by structural empty-One is undefined"
  | .positive held value => .ok (.positive held (SFT.Mathematics.ExactRatioRelations.reciprocal value))

def divideScalar (left right : Scalar) : Except String Scalar :=
  match reciprocalScalar right with
  | .error e => .error e
  | .ok reciprocal => .ok (multiply left reciprocal)

set_option genInjectivity false in
structure Transition (Part Support State ClockState Clock : Type) where
  before : Macrostate
  after : Macrostate
  energy : MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock

theorem Transition.mk.inj {Part Support State ClockState Clock : Type} {before after : Macrostate} {energy : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {before_1 after_1 : Macrostate} {energy_1 : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} (h : Transition.mk before after energy = Transition.mk before_1 after_1 energy_1) :
    before = before_1 ∧ after = after_1 ∧ energy = energy_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Transition.mk.inj_iff {Part Support State ClockState Clock : Type} {before after : Macrostate} {energy : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} {before_1 after_1 : Macrostate} {energy_1 : SFT.Physics.MechanicalWorkEnergy.EnergyTransfer Part Support State ClockState Clock} :
    Transition.mk before after energy = Transition.mk before_1 after_1 energy_1 ↔ before = before_1 ∧ after = after_1 ∧ energy = energy_1 := by
  constructor
  · exact Transition.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


variable {Part Support State ClockState Clock : Type}

def accessibleChange (t : Transition Part Support State ClockState Clock) : Scalar :=
  subtract (.positive .forward (multiplicity t.after)) (.positive .forward (multiplicity t.before))

def thermalCarrier (t : Transition Part Support State ClockState Clock) : Except String Scalar :=
  divideScalar (MechanicalWorkEnergy.energyChange t.energy) (accessibleChange t)

def relativeCarrier (t reference : Transition Part Support State ClockState Clock) : Except String Scalar :=
  match thermalCarrier t with
  | .error e => .error e
  | .ok value => match thermalCarrier reference with
    | .error e => .error e
    | .ok held => divideScalar value held

theorem exactMultiplicity (s : Macrostate) :
    s.members.length * (multiplicity s).denominator = (multiplicity s).numerator * 1 :=
  normalizedValuePreserved _ _ _ _

theorem denominatorEmptyRejected (value : Scalar) :
    divideScalar value .emptyOne = .error "division by structural empty-One is undefined" := rfl

theorem emptyEnergyRetained (held : Orientation) (value : PositiveFraction) :
    divideScalar .emptyOne (.positive held value) = .ok .emptyOne := rfl

theorem exactOrientedQuotient (a b : Orientation) (x y : PositiveFraction) :
    divideScalar (.positive a x) (.positive b y) =
      .ok (.positive (productOrientation a b) (quotientMagnitude x y)) := rfl

theorem exactQuotientMagnitude (x y : PositiveFraction) :
    (x.numerator*y.denominator)*(quotientMagnitude x y).denominator =
      (quotientMagnitude x y).numerator*(x.denominator*y.numerator) := quotientExact x y

theorem noMultiplicityChange (t : Transition Part Support State ClockState Clock)
    (same : multiplicity t.after = multiplicity t.before) : accessibleChange t = .emptyOne := by
  unfold accessibleChange
  rw [same]
  exact subtractSelf _

theorem unchangedMultiplicityBoundary (t : Transition Part Support State ClockState Clock)
    (same : multiplicity t.after = multiplicity t.before) :
    thermalCarrier t = .error "division by structural empty-One is undefined" := by
  unfold thermalCarrier
  rw [noMultiplicityChange t same]
  rfl

theorem exactReferenceReading (t reference : Transition Part Support State ClockState Clock)
    (value held : Scalar) (hv : thermalCarrier t = .ok value) (hr : thermalCarrier reference = .ok held) :
    relativeCarrier t reference = divideScalar value held := by
  unfold relativeCarrier
  rw [hv,hr]

theorem fullMicrostateProvenance (t : Transition Part Support State ClockState Clock) :
    (Transition.mk t.before t.after t.energy : Transition Part Support State ClockState Clock) = t := rfl

theorem retainsAllEnergyInteractions (t : Transition Part Support State ClockState Clock) :
    (MechanicalWorkEnergy.interactionCells t.energy).map Prod.fst = MechanicalEvents.changes t.energy.force.interval :=
  MechanicalWorkEnergy.retainsEveryTransferRow t.energy
end SFT.Physics.ThermoTemperature
