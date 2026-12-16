import SFT.Physics.CollectiveBand
import SFT.Mathematics.GraphPathCompleteness
namespace SFT.Physics.CollectivePhaseOrder
open SFT.Mathematics.GraphOperations SFT.Mathematics.DiscreteObjects

def inducedGraph (cells : CollectiveCoarseGrain.NetworkObservation) (members : List String) : GeneratedGraph :=
 ⟨members,cells.graph.edges.filter (fun edge => has members edge.1 && has members edge.2)⟩

set_option genInjectivity false in
structure OrderedRegion where
 cells : CollectiveCoarseGrain.NetworkObservation
 macrostate : ThermoTemperature.Macrostate
 sameSupport : macrostate.support = cells.graph.nodes
 sameObservation : macrostate.observation = cells.observation
 connected : ∀ a b, a ∈ macrostate.members → b ∈ macrostate.members →
   PathWitness (inducedGraph cells macrostate.members) a b

theorem OrderedRegion.mk.inj {cells : SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {macrostate : SFT.Physics.ThermoTemperature.Macrostate} {sameSupport : SFT.Physics.ThermoTemperature.Macrostate.support macrostate = SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph cells)} {sameObservation : SFT.Physics.ThermoTemperature.Macrostate.observation macrostate = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation cells} {connected : ∀ (a b : String), a ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate → b ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate → SFT.Mathematics.GraphOperations.PathWitness (inducedGraph cells (SFT.Physics.ThermoTemperature.Macrostate.members macrostate)) a b} {cells_1 : SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {macrostate_1 : SFT.Physics.ThermoTemperature.Macrostate} {sameSupport_1 : SFT.Physics.ThermoTemperature.Macrostate.support macrostate_1 = SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph cells_1)} {sameObservation_1 : SFT.Physics.ThermoTemperature.Macrostate.observation macrostate_1 = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation cells_1} {connected_1 : ∀ (a b : String), a ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate_1 → b ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate_1 → SFT.Mathematics.GraphOperations.PathWitness (inducedGraph cells_1 (SFT.Physics.ThermoTemperature.Macrostate.members macrostate_1)) a b} (h : OrderedRegion.mk cells macrostate sameSupport sameObservation connected = OrderedRegion.mk cells_1 macrostate_1 sameSupport_1 sameObservation_1 connected_1) :
    cells = cells_1 ∧ macrostate = macrostate_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem OrderedRegion.mk.inj_iff {cells : SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {macrostate : SFT.Physics.ThermoTemperature.Macrostate} {sameSupport : SFT.Physics.ThermoTemperature.Macrostate.support macrostate = SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph cells)} {sameObservation : SFT.Physics.ThermoTemperature.Macrostate.observation macrostate = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation cells} {connected : ∀ (a b : String), a ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate → b ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate → SFT.Mathematics.GraphOperations.PathWitness (inducedGraph cells (SFT.Physics.ThermoTemperature.Macrostate.members macrostate)) a b} {cells_1 : SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {macrostate_1 : SFT.Physics.ThermoTemperature.Macrostate} {sameSupport_1 : SFT.Physics.ThermoTemperature.Macrostate.support macrostate_1 = SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph cells_1)} {sameObservation_1 : SFT.Physics.ThermoTemperature.Macrostate.observation macrostate_1 = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.observation cells_1} {connected_1 : ∀ (a b : String), a ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate_1 → b ∈ SFT.Physics.ThermoTemperature.Macrostate.members macrostate_1 → SFT.Mathematics.GraphOperations.PathWitness (inducedGraph cells_1 (SFT.Physics.ThermoTemperature.Macrostate.members macrostate_1)) a b} :
    OrderedRegion.mk cells macrostate sameSupport sameObservation connected = OrderedRegion.mk cells_1 macrostate_1 sameSupport_1 sameObservation_1 connected_1 ↔ cells = cells_1 ∧ macrostate = macrostate_1 := by
  constructor
  · exact OrderedRegion.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def fraction (o : OrderedRegion) := ThermoStatisticalWeight.weight o.macrostate

theorem exactOrderedFraction (o : OrderedRegion) :
 o.macrostate.members.length * (fraction o).denominator =
 (fraction o).numerator * o.cells.graph.nodes.length := by
 have h := ThermoStatisticalWeight.exactCensusRatio o.macrostate
 rw [o.sameSupport] at h
 exact h

theorem orderedFractionThroughOne (o : OrderedRegion) :
 (fraction o).numerator ≤ (fraction o).denominator := ThermoStatisticalWeight.throughOne _

theorem positiveOrderedFraction (o : OrderedRegion) : 0 < (fraction o).numerator :=
 ThermoStatisticalWeight.positiveWeight _

theorem everyMemberSharesLabel (o : OrderedRegion) (cell : String) (held : cell ∈ o.macrostate.members) :
 SFT.Mathematics.GeometryTopology.image o.cells.observation cell = some o.macrostate.label := by
 have full := ThermoEntropy.exactHeldFibre o.macrostate
 change o.macrostate.members = SFT.Mathematics.ProbabilityObservations.fibre o.macrostate.support o.macrostate.observation o.macrostate.label at full
 rw [full] at held
 have h := (SFT.Mathematics.ProbabilityObservations.fibreMembership _ _ _ _).mp held
 rw [o.sameObservation] at h
 exact h.2

theorem exactConnectedSupport (o : OrderedRegion) (a b : String)
 (ha : a ∈ o.macrostate.members) (hb : b ∈ o.macrostate.members) :
 PathWitness (inducedGraph o.cells o.macrostate.members) a b := o.connected a b ha hb

-- Symmetry is exactly reversible preservation of the retained region and its
-- induced adjacency relation. Values outside the region do not enter the test.
def symmetry (o : OrderedRegion) (forward backward : String → String) : Prop :=
 (∀ x, x ∈ o.macrostate.members → forward x ∈ o.macrostate.members ∧
   backward x ∈ o.macrostate.members ∧ backward (forward x) = x ∧ forward (backward x) = x) ∧
 (∀ a b, a ∈ o.macrostate.members → b ∈ o.macrostate.members →
   ((forward a,forward b) ∈ (inducedGraph o.cells o.macrostate.members).edges ↔
    (a,b) ∈ (inducedGraph o.cells o.macrostate.members).edges))

theorem identitySymmetry (o : OrderedRegion) : symmetry o id id :=
 ⟨fun _ h => ⟨h,h,rfl,rfl⟩,fun _ _ _ _ => Iff.rfl⟩

def sameSymmetryClass (a b : OrderedRegion) : Prop :=
 ∀ forward backward, symmetry a forward backward ↔ symmetry b forward backward

theorem symmetryClassReflexive (o : OrderedRegion) : sameSymmetryClass o o := fun _ _ => Iff.rfl

theorem symmetryClassTransitive (a b c : OrderedRegion)
 (ab : sameSymmetryClass a b) (bc : sameSymmetryClass b c) : sameSymmetryClass a c :=
 fun f g => (ab f g).trans (bc f g)

def fibreView (o : OrderedRegion) := ThermoEquilibrium.classView o.macrostate

def stableObservation (a b : OrderedRegion) : Prop := fibreView a = fibreView b ∧ sameSymmetryClass a b

set_option genInjectivity false in
structure PhaseTransition where
 before : MechanicalEvents.Event OrderedRegion
 after : MechanicalEvents.Event OrderedRegion
 transfer : MechanicalEvents.Change before after
 fibreChanged : fibreView before.carrier ≠ fibreView after.carrier
 symmetryChanged : ¬ sameSymmetryClass before.carrier after.carrier

theorem PhaseTransition.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : PhaseTransition.mk x0 x1 x2 x3 x4 = PhaseTransition.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, HEq.rfl, HEq.rfl⟩

theorem PhaseTransition.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : PhaseTransition.mk x0 x1 x2 x3 x4 = PhaseTransition.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ HEq x3 y3 ∧ HEq x4 y4 := by
  constructor
  · exact PhaseTransition.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


theorem transitionExcludesStableObservation (t : PhaseTransition) :
 ¬ stableObservation t.before.carrier t.after.carrier := fun h => t.fibreChanged h.1

theorem transitionRetainsBothChanges (t : PhaseTransition) :
 fibreView t.before.carrier ≠ fibreView t.after.carrier ∧
 ¬ sameSymmetryClass t.before.carrier t.after.carrier := ⟨t.fibreChanged,t.symmetryChanged⟩

def transitionTrace (t : PhaseTransition) : MechanicalEvents.Path t.before t.after :=
 .append (.one _) t.transfer

theorem exactTransitionTrace (t : PhaseTransition) :
 MechanicalEvents.events (transitionTrace t) = [t.before,t.after] := rfl

theorem transitionSourceRetained (t : PhaseTransition) :
 MechanicalEvents.sourceRecords (transitionTrace t) = [(t.transfer.sourceIdentity,t.transfer.actionRecord)] := rfl

theorem changedSymmetryWitness (a b : OrderedRegion) (f g : String → String)
 (before : symmetry a f g) (after : ¬ symmetry b f g) : ¬ sameSymmetryClass a b :=
 fun same => after ((same f g).mp before)

abbrev equilibriumFibreCriterion := @ThermoPhaseEquilibrium.coexistenceCriterion
abbrev changedEquilibriumFibreExcluded := @ThermoPhaseEquilibrium.changedSelectedFibreExcludesUnchangedPhase
abbrev reciprocalCarrierConservation := @ThermoPhaseEquilibrium.transitionRetainsAllCarriers
end SFT.Physics.CollectivePhaseOrder
