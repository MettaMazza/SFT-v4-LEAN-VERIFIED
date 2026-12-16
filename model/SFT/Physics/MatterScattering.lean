import SFT.Physics.MatterHadrons
namespace SFT.Physics.MatterScattering
open SFT.Foundation.ExactOperations SFT.Mathematics.ExactRatioRelations

set_option genInjectivity false in
structure Channel where
  incoming : List MatterAntiparticle.Constituent
  outgoing : List MatterAntiparticle.Constituent
  preparation : SFT.Host.Canonical.Value
  detector : SFT.Host.Canonical.Value
  sourceIdentity : String
  successful : Bool

theorem Channel.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : Channel.mk x0 x1 x2 x3 x4 x5 = Channel.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Channel.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : Channel.mk x0 x1 x2 x3 x4 x5 = Channel.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact Channel.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def successes : List Channel → List Channel
  | [] => []
  | c::rest => match c.successful with
    | false => successes rest
    | true => c::successes rest

theorem successExactly (channels : List Channel) (c : Channel) :
    c ∈ successes channels ↔ c ∈ channels ∧ c.successful = true := by
  induction channels with
  | nil => constructor
           · intro h; cases h
           · intro h; cases h.1
  | cons a rest ih =>
    cases h : a.successful <;> simp only [successes,h]
    · constructor
      · intro hc; have z := ih.mp hc; exact ⟨.tail _ z.1,z.2⟩
      · intro hc; cases hc.1 with
        | head => exact Bool.noConfusion (h.symm.trans hc.2)
        | tail _ hm => exact ih.mpr ⟨hm,hc.2⟩
    · constructor
      · intro hc; cases hc with
        | head => exact ⟨.head _,h⟩
        | tail _ hm => have z := ih.mp hm; exact ⟨.tail _ z.1,z.2⟩
      · intro hc; cases hc.1 with
        | head => exact .head _
        | tail _ hm => exact .tail _ (ih.mpr ⟨hm,hc.2⟩)

theorem successfulCountBounded (channels : List Channel) : (successes channels).length ≤ channels.length := by
  induction channels with
  | nil => exact Nat.le_refl _
  | cons a rest ih =>
    cases h : a.successful <;> simp only [successes,h,List.length_cons]
    · exact Nat.le_trans ih (Nat.le_succ _)
    · exact Nat.succ_le_succ ih

set_option genInjectivity false in
structure Observation where
  channels : List Channel
  observed : 0 < (successes channels).length
  geometry : PositiveFraction
  geometryRecord : SFT.Host.Canonical.Value

theorem Observation.mk.inj {channels : List Channel} {observed : 0 < List.length (successes channels)} {geometry : SFT.Foundation.ExactOperations.PositiveFraction} {geometryRecord : SFT.Host.Canonical.Value} {channels_1 : List Channel} {observed_1 : 0 < List.length (successes channels_1)} {geometry_1 : SFT.Foundation.ExactOperations.PositiveFraction} {geometryRecord_1 : SFT.Host.Canonical.Value} (h : Observation.mk channels observed geometry geometryRecord = Observation.mk channels_1 observed_1 geometry_1 geometryRecord_1) :
    channels = channels_1 ∧ geometry = geometry_1 ∧ geometryRecord = geometryRecord_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Observation.mk.inj_iff {channels : List Channel} {observed : 0 < List.length (successes channels)} {geometry : SFT.Foundation.ExactOperations.PositiveFraction} {geometryRecord : SFT.Host.Canonical.Value} {channels_1 : List Channel} {observed_1 : 0 < List.length (successes channels_1)} {geometry_1 : SFT.Foundation.ExactOperations.PositiveFraction} {geometryRecord_1 : SFT.Host.Canonical.Value} :
    Observation.mk channels observed geometry geometryRecord = Observation.mk channels_1 observed_1 geometry_1 geometryRecord_1 ↔ channels = channels_1 ∧ geometry = geometry_1 ∧ geometryRecord = geometryRecord_1 := by
  constructor
  · exact Observation.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


theorem incidentPositive (o : Observation) : 0 < o.channels.length :=
  Nat.lt_of_lt_of_le o.observed (successfulCountBounded o.channels)

def supportRatio (o : Observation) := ratio (successes o.channels).length o.channels.length o.observed (incidentPositive o)

def crossSection (o : Observation) := compose (supportRatio o) o.geometry

theorem exactSupportRatio (o : Observation) :
    (successes o.channels).length * (supportRatio o).denominator = (supportRatio o).numerator * o.channels.length :=
  ratioValue _ _ _ _

theorem exactCrossSection (o : Observation) :
    ((successes o.channels).length * o.geometry.numerator) * (crossSection o).denominator =
      (crossSection o).numerator * (o.channels.length * o.geometry.denominator) :=
  composeRepresents _ _ _ _ _ _ (exactSupportRatio o) rfl

theorem onlyExactCrossSection (o : Observation) (candidate : PositiveFraction)
    (equation : ((successes o.channels).length * o.geometry.numerator) * candidate.denominator =
      candidate.numerator * (o.channels.length * o.geometry.denominator)) : candidate = crossSection o := by
  have hn := Nat.mul_pos o.observed o.geometry.positive
  have hd := Nat.mul_pos (incidentPositive o) (Nat.pos_of_ne_zero o.geometry.denominatorNonzero)
  exact (FieldGeometricDilution.positiveNormalizationRepresents _ _ hn hd candidate equation).symm.trans
    (FieldGeometricDilution.positiveNormalizationRepresents _ _ hn hd (crossSection o) (exactCrossSection o))

def completeMap (o : Observation) := o.channels.map (fun c => (c.incoming,c.outgoing,c.preparation,c.detector,c.sourceIdentity))

theorem everyChannelRetained (o : Observation) (c : Channel) (held : c ∈ o.channels) :
    (c.incoming,c.outgoing,c.preparation,c.detector,c.sourceIdentity) ∈ completeMap o :=
  SFT.Foundation.Count.TraceDerivation.memMap _ _ _ held

theorem completeMapCount (o : Observation) : (completeMap o).length = o.channels.length :=
  SFT.Foundation.CommonRefinement.mapLength _ _

theorem geometryRecordDoesNotSelectMeasure (o : Observation) (record : SFT.Host.Canonical.Value) :
    crossSection {o with geometryRecord := record} = crossSection o := rfl
end SFT.Physics.MatterScattering
