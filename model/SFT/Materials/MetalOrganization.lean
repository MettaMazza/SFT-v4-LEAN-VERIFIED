import SFT.Chemistry.MetallicNetwork
import SFT.Materials.ConductorAccess
import SFT.Materials.Lattice
namespace SFT.Materials.MetalOrganization
open SFT.Mathematics.GraphOperations SFT.Chemistry

set_option genInjectivity false in
structure Record where
 first : String
 rest : List String
 bonding : List Edge
 valid : MetallicNetwork.admissible (first::rest) bonding = true
 connected : MetallicNetwork.connectedCollectiveSupport (first::rest) bonding = true
 access : ConductorAccess.Boundary
 cell : String → String
 cellsHeld : ∀ label, label ∈ access.direct.graph.nodes → cell label ∈ first::rest
 source : String
 target : String
 direct : (source,target) ∈ ConductorAccess.directPaths access
 differentCells : cell source ≠ cell target
 translations : List Lattice.Record
 translationCells : ∀ t, t ∈ translations → ∀ x, x ∈ t.cells.graph.nodes → x ∈ first::rest
 provenance : SFT.Host.Canonical.Value

theorem Record.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} (h : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ HEq x4 y4 ∧ x5 = y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ x8 = y8 ∧ x9 = y9 ∧ HEq x10 y10 ∧ HEq x11 y11 ∧ x12 = y12 ∧ HEq x13 y13 ∧ x14 = y14 := by
  cases h
  exact ⟨rfl, rfl, rfl, HEq.rfl, HEq.rfl, rfl, rfl, HEq.rfl, rfl, rfl, HEq.rfl, HEq.rfl, rfl, HEq.rfl, rfl⟩

theorem Record.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14} : Record.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 = Record.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ HEq x3 y3 ∧ HEq x4 y4 ∧ x5 = y5 ∧ x6 = y6 ∧ HEq x7 y7 ∧ x8 = y8 ∧ x9 = y9 ∧ HEq x10 y10 ∧ HEq x11 y11 ∧ x12 = y12 ∧ HEq x13 y13 ∧ x14 = y14 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩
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
    cases h10
    cases h11
    cases h12
    cases h13
    cases h14
    rfl


variable (r : Record)

theorem atomicConnection (target : String) (held : target ∈ r.first::r.rest) :
 PathWitness (MetallicNetwork.graph (r.first::r.rest) r.bonding) r.first target :=
 (MetallicNetwork.connectedExactlyPaths _ _ _ r.valid).mp r.connected target held

theorem originalBondsRetained (edge : Edge) (held : edge ∈ r.bonding) :
 edge ∈ (MetallicNetwork.graph (r.first::r.rest) r.bonding).edges :=
 MetallicNetwork.sourceEdgesRetained _ _ _ held

theorem gaplessCarrierPath : PathWitness r.access.direct.graph r.source r.target :=
 ((ConductorAccess.directPathExactly r.access r.source r.target).mp r.direct).2.2

theorem conductorClass : ConductorAccess.classify r.access = .conductor := by
 apply (ConductorAccess.conductorExactly r.access).mpr
 intro absent
 have held := r.direct
 rw [absent] at held
 cases held

theorem bothAtomicCells : r.cell r.source ∈ r.first::r.rest ∧ r.cell r.target ∈ r.first::r.rest := by
 have h := (ConductorAccess.directPathExactly r.access r.source r.target).mp r.direct
 exact ⟨r.cellsHeld r.source (r.access.occupiedHeld _ h.1),r.cellsHeld r.target (r.access.accessibleHeld _ h.2.1)⟩

theorem multipleConstituentCells : r.cell r.source ≠ r.cell r.target := r.differentCells

theorem declaredTranslationsStayAtomic (t : Lattice.Record) (held : t ∈ r.translations)
 (n : Nat) (x : String) (member : x ∈ t.cells.graph.nodes) :
 Lattice.translate t n x ∈ r.first::r.rest :=
 r.translationCells t held _ (Lattice.everyTranslationHeld t n x member)

theorem declaredTranslationPreservesBonds (t : Lattice.Record) (n : Nat) (a b : String)
 (ha : a ∈ t.cells.graph.nodes) (hb : b ∈ t.cells.graph.nodes) :
 (Lattice.translate t n a,Lattice.translate t n b) ∈ t.cells.graph.edges ↔ (a,b) ∈ t.cells.graph.edges :=
 Lattice.everyAdjacencyRecurs t n a b ha hb

def record := (r,ConductorAccess.directPaths r.access,ConductorAccess.classify r.access)

theorem completeInputRetained : (record r).1 = r := rfl

def records (rs : List Record) := rs.map record

theorem base : records [r] = [record r] := rfl

theorem successor (rs : List Record) : records (rs++[r]) = records rs++[record r] := by
 induction rs with
 | nil => rfl
 | cons h t ih => exact congrArg (List.cons (record h)) ih
end SFT.Materials.MetalOrganization
