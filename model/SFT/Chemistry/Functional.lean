import SFT.Chemistry.Diastereomer
import SFT.Chemistry.ReactionNetwork
namespace SFT.Chemistry.Functional
open SFT.Mathematics.GraphOperations SFT.Mathematics.DiscreteObjects
open SFT.Foundation.Count.TraceDerivation
open Chirality

-- A local atom-or-group support need not itself be a whole admitted molecule.
set_option genInjectivity false in
structure Group where
 fragment : OrientedMolecule
 positive : fragment.carrier.occurrences≠[]
 namesDistinct : distinct fragment.carrier.occurrences=true
 width : fragment.carrier.occurrences.length=fragment.carrier.elements.length
 endpoints : ∀ edge∈fragment.carrier.bonds,
  edge.1∈fragment.carrier.occurrences ∧ edge.2∈fragment.carrier.occurrences

theorem Group.mk.inj {fragment : SFT.Chemistry.Chirality.OrientedMolecule} {positive : SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment) ≠ []} {namesDistinct : SFT.Mathematics.DiscreteObjects.distinct (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment)) = Bool.true} {width : List.length (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment)) = List.length (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment))} {endpoints : ∀ (edge : SFT.Mathematics.GraphOperations.Edge), edge ∈ SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment) → Prod.fst edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment) ∧ Prod.snd edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment)} {fragment_1 : SFT.Chemistry.Chirality.OrientedMolecule} {positive_1 : SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1) ≠ []} {namesDistinct_1 : SFT.Mathematics.DiscreteObjects.distinct (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1)) = Bool.true} {width_1 : List.length (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1)) = List.length (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1))} {endpoints_1 : ∀ (edge : SFT.Mathematics.GraphOperations.Edge), edge ∈ SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1) → Prod.fst edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1) ∧ Prod.snd edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1)} (h : Group.mk fragment positive namesDistinct width endpoints = Group.mk fragment_1 positive_1 namesDistinct_1 width_1 endpoints_1) :
    fragment = fragment_1 := by
  cases h
  exact rfl

theorem Group.mk.inj_iff {fragment : SFT.Chemistry.Chirality.OrientedMolecule} {positive : SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment) ≠ []} {namesDistinct : SFT.Mathematics.DiscreteObjects.distinct (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment)) = Bool.true} {width : List.length (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment)) = List.length (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment))} {endpoints : ∀ (edge : SFT.Mathematics.GraphOperations.Edge), edge ∈ SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment) → Prod.fst edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment) ∧ Prod.snd edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment)} {fragment_1 : SFT.Chemistry.Chirality.OrientedMolecule} {positive_1 : SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1) ≠ []} {namesDistinct_1 : SFT.Mathematics.DiscreteObjects.distinct (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1)) = Bool.true} {width_1 : List.length (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1)) = List.length (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1))} {endpoints_1 : ∀ (edge : SFT.Mathematics.GraphOperations.Edge), edge ∈ SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1) → Prod.fst edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1) ∧ Prod.snd edge ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier fragment_1)} :
    Group.mk fragment positive namesDistinct width endpoints = Group.mk fragment_1 positive_1 namesDistinct_1 width_1 endpoints_1 ↔ fragment = fragment_1 := by
  constructor
  · exact Group.mk.inj
  · rintro h0
    cases h0
    rfl


def bonded (edges : List Edge) (a b : String) : Prop := (a,b)∈edges ∨ (b,a)∈edges

set_option genInjectivity false in
structure Embedding (g : Group) where
 molecule : OrientedMolecule
 admitted : MolecularCarrier.admit molecule.carrier=.ok molecule.carrier
 image : String → String
 held : ∀ a∈g.fragment.carrier.occurrences, image a∈molecule.carrier.occurrences
 injectiveOn : ∀ a∈g.fragment.carrier.occurrences, ∀ b∈g.fragment.carrier.occurrences, image a=image b → a=b
 elements : ∀ a∈g.fragment.carrier.occurrences,
  MolecularIsomer.lookup a (g.fragment.carrier.occurrences.zip g.fragment.carrier.elements)=
  MolecularIsomer.lookup (image a) (molecule.carrier.occurrences.zip molecule.carrier.elements)
 orientations : ∀ a∈g.fragment.carrier.occurrences,
  wordAt a g.fragment.orientations=wordAt (image a) molecule.orientations
 internal : ∀ a∈g.fragment.carrier.occurrences, ∀ b∈g.fragment.carrier.occurrences,
  bonded g.fragment.carrier.bonds a b ↔ bonded molecule.carrier.bonds (image a) (image b)

theorem Embedding.mk.inj {g : Group} {molecule : SFT.Chemistry.Chirality.OrientedMolecule} {admitted : SFT.Chemistry.MolecularCarrier.admit (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule) = Except.ok (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)} {image : String → String} {held : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)} {injectiveOn : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image a = image b → a = b} {elements : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.MolecularIsomer.lookup a (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)))) = SFT.Chemistry.MolecularIsomer.lookup (image a) (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)))} {orientations : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.Chirality.wordAt a (SFT.Chemistry.Chirality.OrientedMolecule.orientations (Group.fragment g)) = SFT.Chemistry.Chirality.wordAt (image a) (SFT.Chemistry.Chirality.OrientedMolecule.orientations molecule)} {internal : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → (bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) a b ↔ bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)) (image a) (image b))} {molecule_1 : SFT.Chemistry.Chirality.OrientedMolecule} {admitted_1 : SFT.Chemistry.MolecularCarrier.admit (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1) = Except.ok (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)} {image_1 : String → String} {held_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image_1 a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)} {injectiveOn_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image_1 a = image_1 b → a = b} {elements_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.MolecularIsomer.lookup a (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)))) = SFT.Chemistry.MolecularIsomer.lookup (image_1 a) (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)))} {orientations_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.Chirality.wordAt a (SFT.Chemistry.Chirality.OrientedMolecule.orientations (Group.fragment g)) = SFT.Chemistry.Chirality.wordAt (image_1 a) (SFT.Chemistry.Chirality.OrientedMolecule.orientations molecule_1)} {internal_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → (bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) a b ↔ bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)) (image_1 a) (image_1 b))} (h : Embedding.mk molecule admitted image held injectiveOn elements orientations internal = Embedding.mk molecule_1 admitted_1 image_1 held_1 injectiveOn_1 elements_1 orientations_1 internal_1) :
    molecule = molecule_1 ∧ image = image_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Embedding.mk.inj_iff {g : Group} {molecule : SFT.Chemistry.Chirality.OrientedMolecule} {admitted : SFT.Chemistry.MolecularCarrier.admit (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule) = Except.ok (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)} {image : String → String} {held : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)} {injectiveOn : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image a = image b → a = b} {elements : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.MolecularIsomer.lookup a (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)))) = SFT.Chemistry.MolecularIsomer.lookup (image a) (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)))} {orientations : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.Chirality.wordAt a (SFT.Chemistry.Chirality.OrientedMolecule.orientations (Group.fragment g)) = SFT.Chemistry.Chirality.wordAt (image a) (SFT.Chemistry.Chirality.OrientedMolecule.orientations molecule)} {internal : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → (bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) a b ↔ bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule)) (image a) (image b))} {molecule_1 : SFT.Chemistry.Chirality.OrientedMolecule} {admitted_1 : SFT.Chemistry.MolecularCarrier.admit (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1) = Except.ok (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)} {image_1 : String → String} {held_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image_1 a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)} {injectiveOn_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → image_1 a = image_1 b → a = b} {elements_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.MolecularIsomer.lookup a (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)))) = SFT.Chemistry.MolecularIsomer.lookup (image_1 a) (List.zip (SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)) (SFT.Chemistry.MolecularCarrier.Raw.elements (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)))} {orientations_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → SFT.Chemistry.Chirality.wordAt a (SFT.Chemistry.Chirality.OrientedMolecule.orientations (Group.fragment g)) = SFT.Chemistry.Chirality.wordAt (image_1 a) (SFT.Chemistry.Chirality.OrientedMolecule.orientations molecule_1)} {internal_1 : ∀ (a : String), a ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → ∀ (b : String), b ∈ SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g)) → (bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))) a b ↔ bonded (SFT.Chemistry.MolecularCarrier.Raw.bonds (SFT.Chemistry.Chirality.OrientedMolecule.carrier molecule_1)) (image_1 a) (image_1 b))} :
    Embedding.mk molecule admitted image held injectiveOn elements orientations internal = Embedding.mk molecule_1 admitted_1 image_1 held_1 injectiveOn_1 elements_1 orientations_1 internal_1 ↔ molecule = molecule_1 ∧ image = image_1 := by
  constructor
  · exact Embedding.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def imageSupport {g : Group} (e : Embedding g) := g.fragment.carrier.occurrences.map e.image

def crosses {g : Group} (e : Embedding g) (bond : Edge) : Bool :=
 (has (imageSupport e) bond.1 && !has (imageSupport e) bond.2) ||
 (!has (imageSupport e) bond.1 && has (imageSupport e) bond.2)

def boundary {g : Group} (e : Embedding g) := e.molecule.carrier.bonds.filter (crosses e)


theorem completeBoundary {g : Group} (e : Embedding g) (bond : Edge) :
 bond∈boundary e ↔ bond∈e.molecule.carrier.bonds ∧ crosses e bond=true :=
 filterMemberIff _ _ _

theorem everyBoundaryBondRetained {g : Group} (e : Embedding g) (bond : Edge)
 (held : bond∈e.molecule.carrier.bonds) (crossing : crosses e bond=true) : bond∈boundary e :=
 (completeBoundary e bond).mpr ⟨held,crossing⟩

-- The role is selected from an actual generated reaction's retained change ledger.
set_option genInjectivity false in
structure ReactionRole where
 reaction : ReactionIdentity.Reaction
 change : ReactionIdentity.RelationChange
 registered : change∈reaction.firstChange::reaction.furtherChanges

theorem ReactionRole.mk.inj {x0 x1 x2 y0 y1 y2} (h : ReactionRole.mk x0 x1 x2 = ReactionRole.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl⟩

theorem ReactionRole.mk.inj_iff {x0 x1 x2 y0 y1 y2} : ReactionRole.mk x0 x1 x2 = ReactionRole.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 := by
  constructor
  · exact ReactionRole.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def roleTrace (role : ReactionRole) := (role.change.label,role.change.before,role.change.after)

theorem roleActuallyChanges (role : ReactionRole) : role.change.before≠role.change.after := role.change.changed

theorem roleRegistered (role : ReactionRole) : role.change.label∈role.reaction.trace.raw.changedRelations := by
 rw [←role.reaction.allChanges]
 exact memMap _ _ _ role.registered

set_option genInjectivity false in
structure Occurrence (g : Group) where
 embedding : Embedding g
 role : ReactionRole
 context : SFT.Host.Canonical.Value
 source : SFT.Host.Canonical.Value
 moleculeIdentity : String
 participates : moleculeIdentity∈role.reaction.trace.raw.reactants ∨ moleculeIdentity∈role.reaction.trace.raw.products
 atomPlacements : List (String × ReactionIdentity.Placement)
 completeAtoms : atomPlacements.map Prod.fst=g.fragment.carrier.occurrences
 placementsHeld : ∀ row∈atomPlacements, row.2∈role.reaction.placements
 occurrenceIdentity : ∀ row∈atomPlacements, row.2.carrier.label=embedding.image row.1
 moleculeBound : ∀ row∈atomPlacements, row.2.reactant=moleculeIdentity ∨ row.2.product=moleculeIdentity

theorem Occurrence.mk.inj {g : Group} {embedding : Embedding g} {role : ReactionRole} {context source : SFT.Host.Canonical.Value} {moleculeIdentity : String} {participates : moleculeIdentity ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role))) ∨ moleculeIdentity ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role)))} {atomPlacements : List (String × SFT.Chemistry.ReactionIdentity.Placement)} {completeAtoms : List.map Prod.fst atomPlacements = SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))} {placementsHeld : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements → Prod.snd row ∈ SFT.Chemistry.ReactionIdentity.Reaction.placements (ReactionRole.reaction role)} {occurrenceIdentity : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements → SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ReactionIdentity.Placement.carrier (Prod.snd row)) = Embedding.image embedding (Prod.fst row)} {moleculeBound : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements → SFT.Chemistry.ReactionIdentity.Placement.reactant (Prod.snd row) = moleculeIdentity ∨ SFT.Chemistry.ReactionIdentity.Placement.product (Prod.snd row) = moleculeIdentity} {embedding_1 : Embedding g} {role_1 : ReactionRole} {context_1 source_1 : SFT.Host.Canonical.Value} {moleculeIdentity_1 : String} {participates_1 : moleculeIdentity_1 ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role_1))) ∨ moleculeIdentity_1 ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role_1)))} {atomPlacements_1 : List (String × SFT.Chemistry.ReactionIdentity.Placement)} {completeAtoms_1 : List.map Prod.fst atomPlacements_1 = SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))} {placementsHeld_1 : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements_1 → Prod.snd row ∈ SFT.Chemistry.ReactionIdentity.Reaction.placements (ReactionRole.reaction role_1)} {occurrenceIdentity_1 : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements_1 → SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ReactionIdentity.Placement.carrier (Prod.snd row)) = Embedding.image embedding_1 (Prod.fst row)} {moleculeBound_1 : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements_1 → SFT.Chemistry.ReactionIdentity.Placement.reactant (Prod.snd row) = moleculeIdentity_1 ∨ SFT.Chemistry.ReactionIdentity.Placement.product (Prod.snd row) = moleculeIdentity_1} (h : Occurrence.mk embedding role context source moleculeIdentity participates atomPlacements completeAtoms placementsHeld occurrenceIdentity moleculeBound = Occurrence.mk embedding_1 role_1 context_1 source_1 moleculeIdentity_1 participates_1 atomPlacements_1 completeAtoms_1 placementsHeld_1 occurrenceIdentity_1 moleculeBound_1) :
    embedding = embedding_1 ∧ role = role_1 ∧ context = context_1 ∧ source = source_1 ∧ moleculeIdentity = moleculeIdentity_1 ∧ atomPlacements = atomPlacements_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Occurrence.mk.inj_iff {g : Group} {embedding : Embedding g} {role : ReactionRole} {context source : SFT.Host.Canonical.Value} {moleculeIdentity : String} {participates : moleculeIdentity ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role))) ∨ moleculeIdentity ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role)))} {atomPlacements : List (String × SFT.Chemistry.ReactionIdentity.Placement)} {completeAtoms : List.map Prod.fst atomPlacements = SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))} {placementsHeld : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements → Prod.snd row ∈ SFT.Chemistry.ReactionIdentity.Reaction.placements (ReactionRole.reaction role)} {occurrenceIdentity : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements → SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ReactionIdentity.Placement.carrier (Prod.snd row)) = Embedding.image embedding (Prod.fst row)} {moleculeBound : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements → SFT.Chemistry.ReactionIdentity.Placement.reactant (Prod.snd row) = moleculeIdentity ∨ SFT.Chemistry.ReactionIdentity.Placement.product (Prod.snd row) = moleculeIdentity} {embedding_1 : Embedding g} {role_1 : ReactionRole} {context_1 source_1 : SFT.Host.Canonical.Value} {moleculeIdentity_1 : String} {participates_1 : moleculeIdentity_1 ∈ SFT.Chemistry.ReactionIdentity.Raw.reactants (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role_1))) ∨ moleculeIdentity_1 ∈ SFT.Chemistry.ReactionIdentity.Raw.products (SFT.Chemistry.ReactionIdentity.Trace.raw (SFT.Chemistry.ReactionIdentity.Reaction.trace (ReactionRole.reaction role_1)))} {atomPlacements_1 : List (String × SFT.Chemistry.ReactionIdentity.Placement)} {completeAtoms_1 : List.map Prod.fst atomPlacements_1 = SFT.Chemistry.MolecularCarrier.Raw.occurrences (SFT.Chemistry.Chirality.OrientedMolecule.carrier (Group.fragment g))} {placementsHeld_1 : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements_1 → Prod.snd row ∈ SFT.Chemistry.ReactionIdentity.Reaction.placements (ReactionRole.reaction role_1)} {occurrenceIdentity_1 : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements_1 → SFT.Physics.CapabilityValues.HeldLabel.label (SFT.Chemistry.ReactionIdentity.Placement.carrier (Prod.snd row)) = Embedding.image embedding_1 (Prod.fst row)} {moleculeBound_1 : ∀ (row : String × SFT.Chemistry.ReactionIdentity.Placement), row ∈ atomPlacements_1 → SFT.Chemistry.ReactionIdentity.Placement.reactant (Prod.snd row) = moleculeIdentity_1 ∨ SFT.Chemistry.ReactionIdentity.Placement.product (Prod.snd row) = moleculeIdentity_1} :
    Occurrence.mk embedding role context source moleculeIdentity participates atomPlacements completeAtoms placementsHeld occurrenceIdentity moleculeBound = Occurrence.mk embedding_1 role_1 context_1 source_1 moleculeIdentity_1 participates_1 atomPlacements_1 completeAtoms_1 placementsHeld_1 occurrenceIdentity_1 moleculeBound_1 ↔ embedding = embedding_1 ∧ role = role_1 ∧ context = context_1 ∧ source = source_1 ∧ moleculeIdentity = moleculeIdentity_1 ∧ atomPlacements = atomPlacements_1 := by
  constructor
  · exact Occurrence.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


theorem everyGroupAtomHasRetainedFlow {g : Group} (o : Occurrence g)
 (atom : String) (held : atom∈g.fragment.carrier.occurrences) :
 ∃ row∈o.atomPlacements, row.1=atom ∧ row.2∈o.role.reaction.placements ∧
 row.2.carrier.label=o.embedding.image atom ∧
 row.2.product∈o.role.reaction.trace.raw.products := by
 rw [←o.completeAtoms] at held
 obtain ⟨row,member,equal⟩ := memMapPreimage _ _ _ held
 refine ⟨row,member,equal,o.placementsHeld row member,?_,
  o.role.reaction.outputBound row.2 (o.placementsHeld row member)⟩
 rw [←equal]
 exact o.occurrenceIdentity row member

theorem groupFlowConservation {g : Group} (o : Occurrence g)
 (test : ReactionIdentity.HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionIdentity.flows (o.atomPlacements.map Prod.snd))=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionIdentity.flows (o.atomPlacements.map Prod.snd)) :=
 ReactionIdentity.noCarrierLoss _ test

set_option genInjectivity false in
structure Recurrence where
 group : Group
 first : Occurrence group
 second : Occurrence group
 differentMolecules : first.moleculeIdentity≠second.moleculeIdentity
 sameRole : roleTrace first.role=roleTrace second.role
 further : List (Occurrence group)
 allRoles : ∀ o∈further, roleTrace o.role=roleTrace first.role

theorem Recurrence.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Recurrence.mk x0 x1 x2 x3 x4 x5 x6 = Recurrence.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ HEq x1 y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ HEq x6 y6 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl, HEq.rfl, HEq.rfl, HEq.rfl, HEq.rfl⟩

theorem Recurrence.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Recurrence.mk x0 x1 x2 x3 x4 x5 x6 = Recurrence.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ HEq x1 y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 ∧ HEq x5 y5 ∧ HEq x6 y6 := by
  constructor
  · exact Recurrence.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def occurrences (r : Recurrence) := r.first::r.second::r.further

def extend (r : Recurrence) (next : Occurrence r.group)
 (sameRole : roleTrace next.role=roleTrace r.first.role) : Recurrence where
 group := r.group
 first := r.first
 second := r.second
 differentMolecules := r.differentMolecules
 sameRole := r.sameRole
 further := r.further++[next]
 allRoles := by
  intro o held
  cases memAppendCases o r.further [next] held with
  | inl old => exact r.allRoles o old
  | inr added => cases added with
    | head => exact sameRole
    | tail _ impossible => cases impossible

theorem extensionPreservesGroup (r : Recurrence) (next : Occurrence r.group)
 (same : roleTrace next.role=roleTrace r.first.role) : (extend r next same).group=r.group := rfl

theorem extensionHistory (r : Recurrence) (next : Occurrence r.group)
 (same : roleTrace next.role=roleTrace r.first.role) : occurrences (extend r next same)=occurrences r++[next] := rfl

theorem retainsOccurrence (r : Recurrence) (next old : Occurrence r.group)
 (same : roleTrace next.role=roleTrace r.first.role) (held : old∈occurrences r) :
 old∈occurrences (extend r next same) := memAppendLeft _ _ _ held

theorem addsContextBoundOccurrence (r : Recurrence) (next : Occurrence r.group)
 (same : roleTrace next.role=roleTrace r.first.role) : next∈occurrences (extend r next same) :=
 (show next∈occurrences r++[next] from memAppendRight next (occurrences r) [next] (.head []))

def base (g : Group) (first second : Occurrence g)
 (different : first.moleculeIdentity≠second.moleculeIdentity)
 (same : roleTrace first.role=roleTrace second.role) : Recurrence :=
 ⟨g,first,second,different,same,[],by intro o h; cases h⟩

theorem baseOccurrences (g : Group) (first second : Occurrence g)
 (different : first.moleculeIdentity≠second.moleculeIdentity)
 (same : roleTrace first.role=roleTrace second.role) :
 occurrences (base g first second different same)=[first,second] := rfl


theorem roleTraceExactlyLocalChange (a b : ReactionRole) :
 roleTrace a=roleTrace b ↔ a.change.label=b.change.label ∧
 a.change.before=b.change.before ∧ a.change.after=b.change.after := by
 constructor
 · intro h
   exact ⟨congrArg Prod.fst h,congrArg (fun p => p.2.1) h,congrArg (fun p => p.2.2) h⟩
 · intro h
   unfold roleTrace
   rw [h.1,h.2.1,h.2.2]

theorem independentReactionsSameLocalRole (a b : ReactionRole)
 (same : a.change=b.change) : roleTrace a=roleTrace b := by
 unfold roleTrace
 rw [same]

theorem independentEmbeddingsSameLocalRole {g : Group} (a b : Occurrence g)
 (same : a.role.change=b.role.change) : roleTrace a.role=roleTrace b.role :=
 independentReactionsSameLocalRole a.role b.role same

theorem everyOccurrenceRetainsRole (r : Recurrence) (o : Occurrence r.group)
 (held : o∈occurrences r) : roleTrace o.role=roleTrace r.first.role := by
 cases held with
 | head => rfl
 | tail _ held => cases held with
   | head => exact r.sameRole.symm
   | tail _ held => exact r.allRoles o held

theorem everyOccurrenceHasGeneratedChange (r : Recurrence) (o : Occurrence r.group)
 (held : o∈occurrences r) :
 o.role.change.label∈o.role.reaction.trace.raw.changedRelations ∧
 o.role.change.before≠o.role.change.after ∧ roleTrace o.role=roleTrace r.first.role :=
 ⟨roleRegistered o.role,roleActuallyChanges o.role,everyOccurrenceRetainsRole r o held⟩

theorem extensionRetainsBoundary (r : Recurrence) (next old : Occurrence r.group)
 (same : roleTrace next.role=roleTrace r.first.role) (held : old∈occurrences r) :
 ∃ occurrence∈occurrences (extend r next same),
 boundary occurrence.embedding=boundary old.embedding ∧ occurrence.context=old.context ∧ occurrence.source=old.source :=
 ⟨old,retainsOccurrence r next old same held,rfl,rfl,rfl⟩

end SFT.Chemistry.Functional
