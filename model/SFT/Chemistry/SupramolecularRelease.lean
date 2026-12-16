import SFT.Chemistry.MolecularAssembly
namespace SFT.Chemistry.SupramolecularRelease
open SFT.Foundation.Count.TraceDerivation
open SFT.Mathematics.GraphOperations SFT.Mathematics.DiscreteObjects
abbrev Raw := MolecularAssembly.Raw
abbrev Interaction := MolecularAssembly.Interaction

-- The source opening retains both the complete carrier list and its channels.
set_option genInjectivity false in
structure Released where
 carriers : List String
 channels : List Interaction

theorem Released.mk.inj {x0 x1 y0 y1} (h : Released.mk x0 x1 = Released.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Released.mk.inj_iff {x0 x1 y0 y1} : Released.mk x0 x1 = Released.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Released.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def release (raw : Raw) : Released := ⟨raw.carriers,raw.interactions⟩
def reconstruct (opened : Released) : Raw := ⟨opened.carriers,opened.channels⟩

theorem exactReconstruction (raw : Raw) : reconstruct (release raw)=raw := by cases raw; rfl
theorem exactRelease (opened : Released) : release (reconstruct opened)=opened := by cases opened; rfl

theorem closingAfterRelease (assembly : MolecularAssembly.Assembly) :
 MolecularAssembly.admit (reconstruct (release assembly.raw))=.ok assembly.raw := by
 rw [exactReconstruction]
 exact assembly.accepted

theorem everyComponentRecovered (raw : Raw) (name : String) (held : name∈raw.carriers) :
 name∈(release raw).carriers := held

theorem everyChannelRecovered (raw : Raw) (row : Interaction) (held : row∈raw.interactions) :
 row∈(release raw).channels := held

set_option genInjectivity false in
structure NamedComponent where
 name : String
 molecule : MolecularCarrier.Carrier
 identity : EntityIdentity.Entity
 identityName : identity.carrier=name

theorem NamedComponent.mk.inj {name : String} {molecule : SFT.Chemistry.MolecularCarrier.Carrier} {identity : SFT.Chemistry.EntityIdentity.Entity} {identityName : SFT.Chemistry.EntityIdentity.Entity.carrier identity = name} {name_1 : String} {molecule_1 : SFT.Chemistry.MolecularCarrier.Carrier} {identity_1 : SFT.Chemistry.EntityIdentity.Entity} {identityName_1 : SFT.Chemistry.EntityIdentity.Entity.carrier identity_1 = name_1} (h : NamedComponent.mk name molecule identity identityName = NamedComponent.mk name_1 molecule_1 identity_1 identityName_1) :
    name = name_1 ∧ molecule = molecule_1 ∧ identity = identity_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem NamedComponent.mk.inj_iff {name : String} {molecule : SFT.Chemistry.MolecularCarrier.Carrier} {identity : SFT.Chemistry.EntityIdentity.Entity} {identityName : SFT.Chemistry.EntityIdentity.Entity.carrier identity = name} {name_1 : String} {molecule_1 : SFT.Chemistry.MolecularCarrier.Carrier} {identity_1 : SFT.Chemistry.EntityIdentity.Entity} {identityName_1 : SFT.Chemistry.EntityIdentity.Entity.carrier identity_1 = name_1} :
    NamedComponent.mk name molecule identity identityName = NamedComponent.mk name_1 molecule_1 identity_1 identityName_1 ↔ name = name_1 ∧ molecule = molecule_1 ∧ identity = identity_1 := by
  constructor
  · exact NamedComponent.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


set_option genInjectivity false in
structure Recognition where
 row : Interaction
 family : row.channel.family="recognition"

theorem Recognition.mk.inj {row : Interaction} {family : SFT.Physics.CapabilityValues.HeldLabel.family (SFT.Chemistry.MolecularAssembly.Interaction.channel row) = "recognition"} {row_1 : Interaction} {family_1 : SFT.Physics.CapabilityValues.HeldLabel.family (SFT.Chemistry.MolecularAssembly.Interaction.channel row_1) = "recognition"} (h : Recognition.mk row family = Recognition.mk row_1 family_1) :
    row = row_1 := by
  cases h
  exact rfl

theorem Recognition.mk.inj_iff {row : Interaction} {family : SFT.Physics.CapabilityValues.HeldLabel.family (SFT.Chemistry.MolecularAssembly.Interaction.channel row) = "recognition"} {row_1 : Interaction} {family_1 : SFT.Physics.CapabilityValues.HeldLabel.family (SFT.Chemistry.MolecularAssembly.Interaction.channel row_1) = "recognition"} :
    Recognition.mk row family = Recognition.mk row_1 family_1 ↔ row = row_1 := by
  constructor
  · exact Recognition.mk.inj
  · rintro h0
    cases h0
    rfl


set_option genInjectivity false in
structure Whole where
 collective : MolecularAssembly.Collective
 components : List NamedComponent
 completeComponents : components.map NamedComponent.name=collective.assembly.raw.carriers
 completeIdentityRecords : components.map NamedComponent.identity=collective.constituents
 recognition : List Recognition
 completeRecognition : recognition.map Recognition.row=collective.assembly.raw.interactions

theorem Whole.mk.inj {collective : SFT.Chemistry.MolecularAssembly.Collective} {components : List NamedComponent} {completeComponents : List.map NamedComponent.name components = SFT.Chemistry.MolecularAssembly.Raw.carriers (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective))} {completeIdentityRecords : List.map NamedComponent.identity components = SFT.Chemistry.MolecularAssembly.Collective.constituents collective} {recognition : List Recognition} {completeRecognition : List.map Recognition.row recognition = SFT.Chemistry.MolecularAssembly.Raw.interactions (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective))} {collective_1 : SFT.Chemistry.MolecularAssembly.Collective} {components_1 : List NamedComponent} {completeComponents_1 : List.map NamedComponent.name components_1 = SFT.Chemistry.MolecularAssembly.Raw.carriers (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective_1))} {completeIdentityRecords_1 : List.map NamedComponent.identity components_1 = SFT.Chemistry.MolecularAssembly.Collective.constituents collective_1} {recognition_1 : List Recognition} {completeRecognition_1 : List.map Recognition.row recognition_1 = SFT.Chemistry.MolecularAssembly.Raw.interactions (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective_1))} (h : Whole.mk collective components completeComponents completeIdentityRecords recognition completeRecognition = Whole.mk collective_1 components_1 completeComponents_1 completeIdentityRecords_1 recognition_1 completeRecognition_1) :
    collective = collective_1 ∧ components = components_1 ∧ recognition = recognition_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Whole.mk.inj_iff {collective : SFT.Chemistry.MolecularAssembly.Collective} {components : List NamedComponent} {completeComponents : List.map NamedComponent.name components = SFT.Chemistry.MolecularAssembly.Raw.carriers (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective))} {completeIdentityRecords : List.map NamedComponent.identity components = SFT.Chemistry.MolecularAssembly.Collective.constituents collective} {recognition : List Recognition} {completeRecognition : List.map Recognition.row recognition = SFT.Chemistry.MolecularAssembly.Raw.interactions (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective))} {collective_1 : SFT.Chemistry.MolecularAssembly.Collective} {components_1 : List NamedComponent} {completeComponents_1 : List.map NamedComponent.name components_1 = SFT.Chemistry.MolecularAssembly.Raw.carriers (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective_1))} {completeIdentityRecords_1 : List.map NamedComponent.identity components_1 = SFT.Chemistry.MolecularAssembly.Collective.constituents collective_1} {recognition_1 : List Recognition} {completeRecognition_1 : List.map Recognition.row recognition_1 = SFT.Chemistry.MolecularAssembly.Raw.interactions (SFT.Chemistry.MolecularAssembly.Assembly.raw (SFT.Chemistry.MolecularAssembly.Collective.assembly collective_1))} :
    Whole.mk collective components completeComponents completeIdentityRecords recognition completeRecognition = Whole.mk collective_1 components_1 completeComponents_1 completeIdentityRecords_1 recognition_1 completeRecognition_1 ↔ collective = collective_1 ∧ components = components_1 ∧ recognition = recognition_1 := by
  constructor
  · exact Whole.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def releasedComponents (whole : Whole) := whole.components

theorem intactMoleculeRecovered (whole : Whole) (part : NamedComponent) (held : part∈whole.components) :
 part∈releasedComponents whole := held

theorem completeMolecularGraphsRetained (whole : Whole) :
 (releasedComponents whole).map (fun part => part.molecule.raw)=whole.components.map (fun part => part.molecule.raw) := rfl

theorem recognitionTraceRetained (whole : Whole) :
 (release whole.collective.assembly.raw).channels=whole.recognition.map Recognition.row := whole.completeRecognition.symm

theorem collectiveRecurs (whole : Whole) :
 SFT.QuantumComputation.ReversibleModel.phaseAction whole.collective.recurrence.prepared.state
 (whole.collective.actions.flatMap Prod.snd)=.ok whole.collective.recurrence.prepared.state :=
 MolecularAssembly.collectiveRecurrence whole.collective

theorem admittedMultipleSupport (assembly : MolecularAssembly.Assembly) :
 2 ≤ assembly.raw.carriers.length := by
 have accepted := assembly.accepted
 unfold MolecularAssembly.admit at accepted
 apply Nat.le_of_not_gt
 intro small
 have bad : (decide (assembly.raw.carriers.length < 2) || !distinct assembly.raw.carriers) = true := by
   rw [decide_eq_true small]; rfl
 rw [ite_eq_left bad] at accepted
 cases accepted


theorem wholeSupportDistinctFromComponent (whole : Whole) (name : String) :
 whole.collective.assembly.raw.carriers≠[name] := by
 intro same
 have enough := admittedMultipleSupport whole.collective.assembly
 rw [same] at enough
 exact Nat.not_succ_le_self 1 enough

theorem successorReleaseReconstruction (raw : Raw) (fresh anchor : String) (channel : MolecularAssembly.HeldLabel) :
 reconstruct (release (MolecularAssembly.append raw fresh anchor channel))=
 MolecularAssembly.append raw fresh anchor channel := exactReconstruction _

theorem successorRetainsPriorComponents (raw : Raw) (fresh anchor : String) (channel : MolecularAssembly.HeldLabel)
 (prior : String) (held : prior∈raw.carriers) :
 prior∈(release (MolecularAssembly.append raw fresh anchor channel)).carriers :=
 MolecularAssembly.identitiesRetained raw fresh anchor channel prior held

theorem successorRetainsPriorRecognition (raw : Raw) (fresh anchor : String) (channel : MolecularAssembly.HeldLabel)
 (prior : Interaction) (held : prior∈raw.interactions) :
 prior∈(release (MolecularAssembly.append raw fresh anchor channel)).channels :=
 MolecularAssembly.channelsRetained raw fresh anchor channel prior held

def sourceChannel : MolecularAssembly.HeldLabel := ⟨"recognition","complementary-held-labels",rfl,rfl⟩
def originalHostGuest : Raw := ⟨["host","guest"],[⟨"host","guest",sourceChannel⟩]⟩
theorem originalRecognitionCount : MolecularAssembly.interactionCount originalHostGuest=1 := rfl
theorem originalComponentsRecovered : (release originalHostGuest).carriers=["host","guest"] := rfl

theorem originalHostGuestConnected : MolecularCarrier.connected originalHostGuest.carriers (MolecularAssembly.edges originalHostGuest)=true := by
 apply MolecularCarrier.connectedFromPaths
 · intro target held
   cases held with
   | head => exact ⟨[],by decide,rfl⟩
   | tail _ tail =>
     cases tail with
     | head => exact ⟨["host"],by decide,rfl⟩
     | tail _ impossible => cases impossible
 · intro target path
   apply MolecularCarrier.helperNodesKnown _ _ _ target (pathWitnessTarget _ _ _ path)
   intro edge held
   cases held with
   | head => exact ⟨.head _,.tail _ (.head [])⟩
   | tail _ impossible => cases impossible

theorem originalHostGuestAdmitted : MolecularAssembly.admit originalHostGuest=.ok originalHostGuest := by
 unfold MolecularAssembly.admit
 change (if !MolecularCarrier.connected originalHostGuest.carriers (MolecularAssembly.edges originalHostGuest) then _ else _)=_
 rw [originalHostGuestConnected]
 rfl
end SFT.Chemistry.SupramolecularRelease
