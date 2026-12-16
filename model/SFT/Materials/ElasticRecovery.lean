import SFT.InformationScience.ConservationCardinality
import SFT.Materials.MaterialCarrierRetention
namespace SFT.Materials.ElasticRecovery
open SFT.InformationScience SFT.Mathematics.ProbabilityObservations
open SFT.Mathematics.GeometryTopology

-- The whole displacement path is retained as its finite source-to-loaded
-- transformation. Release is computed from its complete predecessor fibres.
set_option genInjectivity false in
structure Path (Composition : Type) where
 source : List String
 transformation : Observation
 valid : ConservationLedger.validateTransformation source transformation = .ok transformation
 reversible : ConservationReverse.isReversible source transformation = .ok true
 sourceState : String → MaterialCarrier.Record Composition
 loadedState : String → MaterialCarrier.Record Composition
 displacementTrace : SFT.Host.Canonical.Value
 elasticBoundary : SFT.Host.Canonical.Value

theorem Path.mk.inj {Composition : Type} {source : List String} {transformation : SFT.Mathematics.ProbabilityObservations.Observation} {valid : SFT.InformationScience.ConservationLedger.validateTransformation source transformation = Except.ok transformation} {reversible : SFT.InformationScience.ConservationReverse.isReversible source transformation = Except.ok Bool.true} {sourceState loadedState : String → SFT.Materials.MaterialCarrier.Record Composition} {displacementTrace elasticBoundary : SFT.Host.Canonical.Value} {source_1 : List String} {transformation_1 : SFT.Mathematics.ProbabilityObservations.Observation} {valid_1 : SFT.InformationScience.ConservationLedger.validateTransformation source_1 transformation_1 = Except.ok transformation_1} {reversible_1 : SFT.InformationScience.ConservationReverse.isReversible source_1 transformation_1 = Except.ok Bool.true} {sourceState_1 loadedState_1 : String → SFT.Materials.MaterialCarrier.Record Composition} {displacementTrace_1 elasticBoundary_1 : SFT.Host.Canonical.Value} (h : Path.mk source transformation valid reversible sourceState loadedState displacementTrace elasticBoundary = Path.mk source_1 transformation_1 valid_1 reversible_1 sourceState_1 loadedState_1 displacementTrace_1 elasticBoundary_1) :
    source = source_1 ∧ transformation = transformation_1 ∧ sourceState = sourceState_1 ∧ loadedState = loadedState_1 ∧ displacementTrace = displacementTrace_1 ∧ elasticBoundary = elasticBoundary_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Path.mk.inj_iff {Composition : Type} {source : List String} {transformation : SFT.Mathematics.ProbabilityObservations.Observation} {valid : SFT.InformationScience.ConservationLedger.validateTransformation source transformation = Except.ok transformation} {reversible : SFT.InformationScience.ConservationReverse.isReversible source transformation = Except.ok Bool.true} {sourceState loadedState : String → SFT.Materials.MaterialCarrier.Record Composition} {displacementTrace elasticBoundary : SFT.Host.Canonical.Value} {source_1 : List String} {transformation_1 : SFT.Mathematics.ProbabilityObservations.Observation} {valid_1 : SFT.InformationScience.ConservationLedger.validateTransformation source_1 transformation_1 = Except.ok transformation_1} {reversible_1 : SFT.InformationScience.ConservationReverse.isReversible source_1 transformation_1 = Except.ok Bool.true} {sourceState_1 loadedState_1 : String → SFT.Materials.MaterialCarrier.Record Composition} {displacementTrace_1 elasticBoundary_1 : SFT.Host.Canonical.Value} :
    Path.mk source transformation valid reversible sourceState loadedState displacementTrace elasticBoundary = Path.mk source_1 transformation_1 valid_1 reversible_1 sourceState_1 loadedState_1 displacementTrace_1 elasticBoundary_1 ↔ source = source_1 ∧ transformation = transformation_1 ∧ sourceState = sourceState_1 ∧ loadedState = loadedState_1 ∧ displacementTrace = displacementTrace_1 ∧ elasticBoundary = elasticBoundary_1 := by
  constructor
  · exact Path.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def releaseLabel {C : Type} (p : Path C) (loaded : String) : Option String :=
 match ConservationReverse.predecessorRecord (fibre p.source p.transformation loaded) with
 | .unique original => some original
 | .heldLabels _ => none

def release {C : Type} (p : Path C) (loaded : String) : Option (MaterialCarrier.Record C) :=
 (releaseLabel p loaded).map p.sourceState

theorem uniqueOriginalFibre {C : Type} (p : Path C) (original loaded : String)
 (held : original ∈ p.source) (displaced : image p.transformation original = some loaded) :
 fibre p.source p.transformation loaded = [original] := by
 have labels := (SFT.InformationScience.MutualObservation.labelsMeaning _ _ _).mpr ⟨original,held,displaced⟩
 obtain ⟨state,single⟩ := (ConservationCardinality.reversibleIffSingletonFibres _ _ p.valid).mp p.reversible loaded labels
 have member := (fibreMembership _ _ _ _).mpr ⟨held,displaced⟩
 rw [single] at member
 have same : original = state := by
  cases member with
  | head => rfl
  | tail _ absent => cases absent
 rw [same]
 exact single

theorem labelReturns {C : Type} (p : Path C) (original loaded : String)
 (held : original ∈ p.source) (displaced : image p.transformation original = some loaded) :
 releaseLabel p loaded = some original := by
 unfold releaseLabel
 rw [uniqueOriginalFibre p original loaded held displaced]
 rfl

theorem canonicalStateReturns {C : Type} (p : Path C) (original loaded : String)
 (held : original ∈ p.source) (displaced : image p.transformation original = some loaded) :
 release p loaded = some (p.sourceState original) := by
 unfold release
 rw [labelReturns p original loaded held displaced]
 rfl

theorem everyConstituentReturns {C : Type} (p : Path C) (original loaded : String)
 (held : original ∈ p.source) (displaced : image p.transformation original = some loaded) :
 (release p loaded).map MaterialCarrier.Record.constituents = some (p.sourceState original).constituents := by
 rw [canonicalStateReturns p original loaded held displaced]
 rfl

theorem everyAdjacencyReturns {C : Type} (p : Path C) (original loaded : String)
 (held : original ∈ p.source) (displaced : image p.transformation original = some loaded) :
 (release p loaded).map MaterialCarrier.Record.bonding = some (p.sourceState original).bonding := by
 rw [canonicalStateReturns p original loaded held displaced]
 rfl

def record {C : Type} (p : Path C) (original loaded : String) :=
 (p,p.sourceState original,p.loadedState loaded,release p loaded)

theorem displacementTraceRetained {C : Type} (p : Path C) (original loaded : String) :
 (record p original loaded).1.displacementTrace = p.displacementTrace := rfl

theorem elasticBoundaryRetained {C : Type} (p : Path C) (original loaded : String) :
 (record p original loaded).1.elasticBoundary = p.elasticBoundary := rfl

set_option genInjectivity false in
structure Row (C : Type) where
 path : Path C
 original : String
 loaded : String
 held : original ∈ path.source
 displaced : image path.transformation original = some loaded

theorem Row.mk.inj {C : Type} {path : Path C} {original loaded : String} {held : original ∈ Path.source path} {displaced : SFT.Mathematics.GeometryTopology.image (Path.transformation path) original = Option.some loaded} {path_1 : Path C} {original_1 loaded_1 : String} {held_1 : original_1 ∈ Path.source path_1} {displaced_1 : SFT.Mathematics.GeometryTopology.image (Path.transformation path_1) original_1 = Option.some loaded_1} (h : Row.mk path original loaded held displaced = Row.mk path_1 original_1 loaded_1 held_1 displaced_1) :
    path = path_1 ∧ original = original_1 ∧ loaded = loaded_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Row.mk.inj_iff {C : Type} {path : Path C} {original loaded : String} {held : original ∈ Path.source path} {displaced : SFT.Mathematics.GeometryTopology.image (Path.transformation path) original = Option.some loaded} {path_1 : Path C} {original_1 loaded_1 : String} {held_1 : original_1 ∈ Path.source path_1} {displaced_1 : SFT.Mathematics.GeometryTopology.image (Path.transformation path_1) original_1 = Option.some loaded_1} :
    Row.mk path original loaded held displaced = Row.mk path_1 original_1 loaded_1 held_1 displaced_1 ↔ path = path_1 ∧ original = original_1 ∧ loaded = loaded_1 := by
  constructor
  · exact Row.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def records {C : Type} (rows : List (Row C)) := rows.map (fun r => record r.path r.original r.loaded)

theorem allReleaseRowsReturn {C : Type} (rows : List (Row C)) :
 rows.map (fun r => release r.path r.loaded) = rows.map (fun r => some (r.path.sourceState r.original)) := by
 induction rows with
 | nil => rfl
 | cons head rest ih =>
  change release head.path head.loaded :: _ = some (head.path.sourceState head.original) :: _
  rw [canonicalStateReturns head.path head.original head.loaded head.held head.displaced,ih]

theorem base {C : Type} (r : Row C) : records [r] = [record r.path r.original r.loaded] := rfl

theorem successor {C : Type} (rows : List (Row C)) (next : Row C) :
 records (rows ++ [next]) = records rows ++ [record next.path next.original next.loaded] := by
 induction rows with
 | nil => rfl
 | cons head rest ih => exact congrArg (List.cons (record head.path head.original head.loaded)) ih

end SFT.Materials.ElasticRecovery
