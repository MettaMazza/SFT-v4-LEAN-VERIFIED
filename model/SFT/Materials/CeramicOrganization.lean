import SFT.Chemistry.IonicPairing
import SFT.Chemistry.CovalentSharing
import SFT.Chemistry.ChemicalPhase
import SFT.Materials.MaterialCarrier
import SFT.Materials.GrainBoundary
namespace SFT.Materials.CeramicOrganization
open SFT.Chemistry

set_option genInjectivity false in
inductive LocalJoin (Carrier : Type) where
 | ionic : IonicPairing.Pair → LocalJoin Carrier
 | covalent : CovalentSharing.Shared Carrier → LocalJoin Carrier

theorem LocalJoin.covalent.inj {Carrier : Type} {a a_1 : SFT.Chemistry.CovalentSharing.Shared Carrier} (h : LocalJoin.covalent a = LocalJoin.covalent a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem LocalJoin.covalent.inj_iff {Carrier : Type} {a a_1 : SFT.Chemistry.CovalentSharing.Shared Carrier} :
    LocalJoin.covalent a = LocalJoin.covalent a_1 ↔ a = a_1 := by
  constructor
  · exact LocalJoin.covalent.inj
  · rintro h0
    cases h0
    rfl

theorem LocalJoin.ionic.inj {Carrier : Type} {a a_1 : SFT.Chemistry.IonicPairing.Pair} (h : @LocalJoin.ionic Carrier a = @LocalJoin.ionic Carrier a_1) :
    a = a_1 := by
  cases h
  exact rfl

theorem LocalJoin.ionic.inj_iff {Carrier : Type} {a a_1 : SFT.Chemistry.IonicPairing.Pair} :
    @LocalJoin.ionic Carrier a = @LocalJoin.ionic Carrier a_1 ↔ a = a_1 := by
  constructor
  · exact LocalJoin.ionic.inj
  · rintro h0
    cases h0
    rfl


def endpoints {Carrier : Type} : LocalJoin Carrier → String × String
 | .ionic p => (p.left.occurrence,p.right.occurrence)
 | .covalent p => (p.leftNucleus,p.rightNucleus)

def kind {Carrier : Type} : LocalJoin Carrier → String
 | .ionic _ => "ionic"
 | .covalent _ => "covalent"

def bondRow {Carrier : Type} (j : LocalJoin Carrier) := ((endpoints j).1,(endpoints j).2,kind j)

set_option genInjectivity false in
structure Record (Carrier : Type) where
 material : MaterialCarrier.Record Carrier
 inorganicNonmetallicSource : SFT.Host.Canonical.Value
 joins : List (LocalJoin Carrier)
 completeBonding : material.bonding = joins.map bondRow
 phase : ChemicalPhase.Boundary
 grains : List GrainBoundary.Carrier
 support : List String
 solid : List String
 pores : List String
 completePartition : ∀ x, x ∈ support ↔ x ∈ solid ∨ x ∈ pores
 disjoint : ∀ x, x ∈ solid → x ∈ pores → False
 phaseSupport : phase.graph.nodes = support
 grainSupport : ∀ g, g ∈ grains → ∀ x, x ∈ g.lattice.cells.graph.nodes → x ∈ solid
 joinSupport : ∀ j, j ∈ joins → (endpoints j).1 ∈ solid ∧ (endpoints j).2 ∈ solid
 processingConditions : SFT.Host.Canonical.Value

theorem Record.mk.inj {Carrier : Type} {material : SFT.Materials.MaterialCarrier.Record Carrier} {inorganicNonmetallicSource : SFT.Host.Canonical.Value} {joins : List (LocalJoin Carrier)} {completeBonding : SFT.Materials.MaterialCarrier.Record.bonding material = List.map bondRow joins} {phase : SFT.Chemistry.ChemicalPhase.Boundary} {grains : List SFT.Materials.GrainBoundary.Carrier} {support solid pores : List String} {completePartition : ∀ (x : String), x ∈ support ↔ x ∈ solid ∨ x ∈ pores} {disjoint : ∀ (x : String), x ∈ solid → x ∈ pores → False} {phaseSupport : SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Chemistry.ChemicalPhase.Boundary.graph phase) = support} {grainSupport : ∀ (g : SFT.Materials.GrainBoundary.Carrier), g ∈ grains → ∀ (x : String), x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Materials.GrainBoundary.Carrier.lattice g))) → x ∈ solid} {joinSupport : ∀ (j : LocalJoin Carrier), j ∈ joins → Prod.fst (endpoints j) ∈ solid ∧ Prod.snd (endpoints j) ∈ solid} {processingConditions : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record Carrier} {inorganicNonmetallicSource_1 : SFT.Host.Canonical.Value} {joins_1 : List (LocalJoin Carrier)} {completeBonding_1 : SFT.Materials.MaterialCarrier.Record.bonding material_1 = List.map bondRow joins_1} {phase_1 : SFT.Chemistry.ChemicalPhase.Boundary} {grains_1 : List SFT.Materials.GrainBoundary.Carrier} {support_1 solid_1 pores_1 : List String} {completePartition_1 : ∀ (x : String), x ∈ support_1 ↔ x ∈ solid_1 ∨ x ∈ pores_1} {disjoint_1 : ∀ (x : String), x ∈ solid_1 → x ∈ pores_1 → False} {phaseSupport_1 : SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Chemistry.ChemicalPhase.Boundary.graph phase_1) = support_1} {grainSupport_1 : ∀ (g : SFT.Materials.GrainBoundary.Carrier), g ∈ grains_1 → ∀ (x : String), x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Materials.GrainBoundary.Carrier.lattice g))) → x ∈ solid_1} {joinSupport_1 : ∀ (j : LocalJoin Carrier), j ∈ joins_1 → Prod.fst (endpoints j) ∈ solid_1 ∧ Prod.snd (endpoints j) ∈ solid_1} {processingConditions_1 : SFT.Host.Canonical.Value} (h : Record.mk material inorganicNonmetallicSource joins completeBonding phase grains support solid pores completePartition disjoint phaseSupport grainSupport joinSupport processingConditions = Record.mk material_1 inorganicNonmetallicSource_1 joins_1 completeBonding_1 phase_1 grains_1 support_1 solid_1 pores_1 completePartition_1 disjoint_1 phaseSupport_1 grainSupport_1 joinSupport_1 processingConditions_1) :
    material = material_1 ∧ inorganicNonmetallicSource = inorganicNonmetallicSource_1 ∧ joins = joins_1 ∧ phase = phase_1 ∧ grains = grains_1 ∧ support = support_1 ∧ solid = solid_1 ∧ pores = pores_1 ∧ processingConditions = processingConditions_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {Carrier : Type} {material : SFT.Materials.MaterialCarrier.Record Carrier} {inorganicNonmetallicSource : SFT.Host.Canonical.Value} {joins : List (LocalJoin Carrier)} {completeBonding : SFT.Materials.MaterialCarrier.Record.bonding material = List.map bondRow joins} {phase : SFT.Chemistry.ChemicalPhase.Boundary} {grains : List SFT.Materials.GrainBoundary.Carrier} {support solid pores : List String} {completePartition : ∀ (x : String), x ∈ support ↔ x ∈ solid ∨ x ∈ pores} {disjoint : ∀ (x : String), x ∈ solid → x ∈ pores → False} {phaseSupport : SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Chemistry.ChemicalPhase.Boundary.graph phase) = support} {grainSupport : ∀ (g : SFT.Materials.GrainBoundary.Carrier), g ∈ grains → ∀ (x : String), x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Materials.GrainBoundary.Carrier.lattice g))) → x ∈ solid} {joinSupport : ∀ (j : LocalJoin Carrier), j ∈ joins → Prod.fst (endpoints j) ∈ solid ∧ Prod.snd (endpoints j) ∈ solid} {processingConditions : SFT.Host.Canonical.Value} {material_1 : SFT.Materials.MaterialCarrier.Record Carrier} {inorganicNonmetallicSource_1 : SFT.Host.Canonical.Value} {joins_1 : List (LocalJoin Carrier)} {completeBonding_1 : SFT.Materials.MaterialCarrier.Record.bonding material_1 = List.map bondRow joins_1} {phase_1 : SFT.Chemistry.ChemicalPhase.Boundary} {grains_1 : List SFT.Materials.GrainBoundary.Carrier} {support_1 solid_1 pores_1 : List String} {completePartition_1 : ∀ (x : String), x ∈ support_1 ↔ x ∈ solid_1 ∨ x ∈ pores_1} {disjoint_1 : ∀ (x : String), x ∈ solid_1 → x ∈ pores_1 → False} {phaseSupport_1 : SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Chemistry.ChemicalPhase.Boundary.graph phase_1) = support_1} {grainSupport_1 : ∀ (g : SFT.Materials.GrainBoundary.Carrier), g ∈ grains_1 → ∀ (x : String), x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (SFT.Materials.GrainBoundary.Carrier.lattice g))) → x ∈ solid_1} {joinSupport_1 : ∀ (j : LocalJoin Carrier), j ∈ joins_1 → Prod.fst (endpoints j) ∈ solid_1 ∧ Prod.snd (endpoints j) ∈ solid_1} {processingConditions_1 : SFT.Host.Canonical.Value} :
    Record.mk material inorganicNonmetallicSource joins completeBonding phase grains support solid pores completePartition disjoint phaseSupport grainSupport joinSupport processingConditions = Record.mk material_1 inorganicNonmetallicSource_1 joins_1 completeBonding_1 phase_1 grains_1 support_1 solid_1 pores_1 completePartition_1 disjoint_1 phaseSupport_1 grainSupport_1 joinSupport_1 processingConditions_1 ↔ material = material_1 ∧ inorganicNonmetallicSource = inorganicNonmetallicSource_1 ∧ joins = joins_1 ∧ phase = phase_1 ∧ grains = grains_1 ∧ support = support_1 ∧ solid = solid_1 ∧ pores = pores_1 ∧ processingConditions = processingConditions_1 := by
  constructor
  · exact Record.mk.inj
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


variable {Carrier : Type}

theorem ionicLocalClosure (p : IonicPairing.Pair) :
 SFT.Physics.FieldElectricDistinction.interaction (IonicPairing.physicalCharge p.left) (IonicPairing.physicalCharge p.right) = .oppositeHeld :=
 IonicPairing.opposedInteraction p

theorem covalentSameCarrier (p : CovalentSharing.Shared Carrier) :
 CovalentSharing.access p .left = CovalentSharing.access p .right := CovalentSharing.oneCarrierBothCentres p

theorem covalentDistinctCentres (p : CovalentSharing.Shared Carrier) :
 (endpoints (.covalent p)).1 ≠ (endpoints (.covalent p)).2 := p.distinctNuclei

theorem allBondsAccounted (r : Record Carrier) : r.material.bonding = r.joins.map bondRow := r.completeBonding

theorem noThirdJoiningRule (j : LocalJoin Carrier) :
 (∃ p, j = .ionic p) ∨ (∃ p, j = .covalent p) := by
 cases j with
 | ionic p => exact .inl ⟨p,rfl⟩
 | covalent p => exact .inr ⟨p,rfl⟩

theorem poreIsRetainedSupport (r : Record Carrier) (x : String) (held : x ∈ r.pores) : x ∈ r.support :=
 (r.completePartition x).mpr (.inr held)

theorem poreDistinctFromSolid (r : Record Carrier) (x : String) (held : x ∈ r.pores) : x ∉ r.solid :=
 fun solid => r.disjoint x solid held

theorem grainOrientationRetained (g : GrainBoundary.Carrier) (a b c : String)
 (left : GrainBoundary.grain g a b) (right : GrainBoundary.grain g a c) :
 g.orientation b = g.orientation c := GrainBoundary.grainCoherent left right

theorem phaseMemberInBulk (r : Record Carrier) (root x : String) (held : ChemicalPhase.InPhase r.phase root x) : x ∈ r.support := by
 have h := (ChemicalPhase.homogeneousMember r.phase root x held).1
 rw [r.phaseSupport] at h
 exact h

theorem grainMemberSolid (r : Record Carrier) (g : GrainBoundary.Carrier) (listed : g ∈ r.grains)
 (root x : String) (held : GrainBoundary.grain g root x) : x ∈ r.solid :=
 r.grainSupport g listed x (GrainBoundary.joinedHeld held).2

def interfaces (r : Record Carrier) := r.grains.map (fun g => (g,GrainBoundary.boundaryEdges g))

theorem allGrainsRetained (r : Record Carrier) : (interfaces r).map Prod.fst = r.grains := by
 unfold interfaces
 generalize r.grains = gs
 induction gs with
 | nil => rfl
 | cons g gs ih => exact congrArg (List.cons g) ih

def record (r : Record Carrier) := (r,r.joins.map bondRow,interfaces r)

theorem completeInputRetained (r : Record Carrier) : (record r).1 = r := rfl

def records (rs : List (Record Carrier)) := rs.map record

theorem base (r : Record Carrier) : records [r] = [record r] := rfl

theorem successor (rs : List (Record Carrier)) (r : Record Carrier) : records (rs++[r]) = records rs++[record r] := by
 induction rs with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.CeramicOrganization
