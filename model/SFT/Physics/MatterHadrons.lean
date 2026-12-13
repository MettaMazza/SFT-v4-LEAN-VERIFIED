import SFT.Physics.MatterSpectrum
namespace SFT.Physics.MatterHadrons
open SFT.Foundation.ExactOperations

set_option genInjectivity false in
structure Joint where
  whole : MatterAntiparticle.Constituent
  returnTrace : List String
  fullPeriod : returnTrace.length = whole.word.state.phaseCycle.length
  first : MatterAntiparticle.Constituent
  second : MatterAntiparticle.Constituent
  rest : List MatterAntiparticle.Constituent
  internalTransfers : MechanicalConservation.Network (Fin (rest.length + 2)) (String × MechanicalLocation.Held)
  totalCarriers : List SFT.Host.Canonical.Value
  name : String

theorem Joint.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} (h : Joint.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Joint.mk y0 y1 y2 y3 y4 y5 y6 y7 y8) : x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ HEq x6 y6 ∧ x7 = y7 ∧ x8 = y8 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, rfl, rfl, rfl, HEq.rfl, rfl, rfl⟩

theorem Joint.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 y0 y1 y2 y3 y4 y5 y6 y7 y8} : Joint.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 = Joint.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 ↔ x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ HEq x6 y6 ∧ x7 = y7 ∧ x8 = y8 := by
  constructor
  · exact Joint.mk.inj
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


def constituents (j : Joint) := j.first :: j.second :: j.rest

def external (j : Joint) := (j.totalCarriers,j.whole.inertial)

def description (j : Joint) : MatterSpectrum.Description (List SFT.Host.Canonical.Value × PositiveFraction) :=
  ⟨j.whole,j.returnTrace,j.fullPeriod,j.name,external j,[constituents j]⟩

theorem multipleConstituents (j : Joint) : 2 ≤ (constituents j).length :=
  Nat.le_add_left 2 j.rest.length

theorem boundaryClosedSource (j : Joint) (t : MechanicalConservation.Transfer (Fin (j.rest.length + 2)) (String × MechanicalLocation.Held))
    (_held : t ∈ j.internalTransfers) : t.source.val < j.rest.length + 2 ∧ t.destination.val < j.rest.length + 2 :=
  ⟨t.source.isLt,t.destination.isLt⟩

theorem allInternalLabelsPaired (j : Joint) :
    MechanicalConservation.outgoingSupport j.internalTransfers = MechanicalConservation.incomingSupport j.internalTransfers :=
  MechanicalConservation.completeConservation j.internalTransfers

theorem everyInternalAggregatePaired (j : Joint) {Result : Type}
    (aggregate : List (String × MechanicalLocation.Held) → Result) :
    aggregate (MechanicalConservation.outgoingSupport j.internalTransfers) =
      aggregate (MechanicalConservation.incomingSupport j.internalTransfers) :=
  congrArg aggregate (allInternalLabelsPaired j)

theorem externalRetainsTotalAndInertia (j : Joint) :
    (external j).1 = j.totalCarriers ∧ (external j).2 = j.whole.inertial ∧ 0 < (external j).2.numerator :=
  ⟨rfl,rfl,j.whole.inertial.positive⟩

theorem internalRearrangementNotSeparatelyObservable (j : Joint)
    (network : MechanicalConservation.Network (Fin (j.rest.length + 2)) (String × MechanicalLocation.Held)) :
    external {j with internalTransfers := network} = external j := rfl

theorem noExternalReadingSeparatesSameTotals (a b : Joint) (same : external a = external b)
    {Reading : Type} (read : (List SFT.Host.Canonical.Value × PositiveFraction) → Reading) :
    read (external a) = read (external b) := congrArg read same

theorem closedCompositeExcludedFromElementary (j : Joint)
    (rows : List (MatterSpectrum.Description (List SFT.Host.Canonical.Value × PositiveFraction))) :
    description j ∉ MatterSpectrum.elementary rows :=
  MatterSpectrum.properCompositeExcluded rows (description j) (constituents j) (.head _)

theorem jointRecurrenceRetained (j : Joint) :
    SFT.QuantumComputation.ReversibleModel.phaseAction j.whole.word.state j.returnTrace = .ok j.whole.word.state :=
  QuantumPhysicalSpin.fullOrientationRecurrenceReturns _ _ j.fullPeriod
end SFT.Physics.MatterHadrons
