import SFT.Materials.Lattice
import SFT.Chemistry.MolecularCarrier
namespace SFT.Materials.GlassOrganization
open SFT.Physics

-- MATERIALS_OBLIGATIONS[63]: local recurrence and noncrystalline translation
-- are separate source distinctions. Neither is replaced by diffraction order.
set_option genInjectivity false in
structure Carrier where
 cells : CollectiveCoarseGrain.NetworkObservation
 word : String → List String
 connected : SFT.Chemistry.MolecularCarrier.connected cells.graph.nodes cells.graph.edges = true
 localRecurrence : String → MechanicalDuration.Recurrence (List String)
 localBound : ∀ x ∈ cells.graph.nodes, (localRecurrence x).first.carrier = word x

theorem Carrier.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Carrier.mk x0 x1 x2 x3 x4 = Carrier.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ x3 = y3 ∧ HEq x4 y4 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, rfl, HEq.rfl⟩

theorem Carrier.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Carrier.mk x0 x1 x2 x3 x4 = Carrier.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ HEq x2 y2 ∧ x3 = y3 ∧ HEq x4 y4 := by
  constructor
  · exact Carrier.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


set_option genInjectivity false in
structure CrystallineTranslation (c : Carrier) where
 translation : Lattice.Record
 sameGraph : translation.cells.graph = c.cells.graph
 sameWord : ∀ x, translation.word x = c.word x
 moved : ∃ x ∈ c.cells.graph.nodes, translation.shift x ≠ x

theorem CrystallineTranslation.mk.inj {c : Carrier} {translation : SFT.Materials.Lattice.Record} {sameGraph : SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells translation) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)} {sameWord : ∀ (x : String), SFT.Physics.CollectiveLattice.Translation.word translation x = Carrier.word c x} {moved : ∃ x, x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)) ∧ SFT.Physics.CollectiveLattice.Translation.shift translation x ≠ x} {translation_1 : SFT.Materials.Lattice.Record} {sameGraph_1 : SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells translation_1) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)} {sameWord_1 : ∀ (x : String), SFT.Physics.CollectiveLattice.Translation.word translation_1 x = Carrier.word c x} {moved_1 : ∃ x, x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)) ∧ SFT.Physics.CollectiveLattice.Translation.shift translation_1 x ≠ x} (h : CrystallineTranslation.mk translation sameGraph sameWord moved = CrystallineTranslation.mk translation_1 sameGraph_1 sameWord_1 moved_1) :
    translation = translation_1 := by
  cases h
  exact rfl

theorem CrystallineTranslation.mk.inj_iff {c : Carrier} {translation : SFT.Materials.Lattice.Record} {sameGraph : SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells translation) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)} {sameWord : ∀ (x : String), SFT.Physics.CollectiveLattice.Translation.word translation x = Carrier.word c x} {moved : ∃ x, x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)) ∧ SFT.Physics.CollectiveLattice.Translation.shift translation x ≠ x} {translation_1 : SFT.Materials.Lattice.Record} {sameGraph_1 : SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells translation_1) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)} {sameWord_1 : ∀ (x : String), SFT.Physics.CollectiveLattice.Translation.word translation_1 x = Carrier.word c x} {moved_1 : ∃ x, x ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (Carrier.cells c)) ∧ SFT.Physics.CollectiveLattice.Translation.shift translation_1 x ≠ x} :
    CrystallineTranslation.mk translation sameGraph sameWord moved = CrystallineTranslation.mk translation_1 sameGraph_1 sameWord_1 moved_1 ↔ translation = translation_1 := by
  constructor
  · exact CrystallineTranslation.mk.inj
  · rintro h0
    cases h0
    rfl


-- Exactly the source's absence of a crystalline translation class.
def noncrystalline (c : Carrier) : Prop := ¬ Nonempty (CrystallineTranslation c)

set_option genInjectivity false in
structure Record (Clock : Type) where
 first : MechanicalEvents.Event Carrier
 last : MechanicalEvents.Event Carrier
 history : MechanicalEvents.Path first last
 glassBoundary : noncrystalline last.carrier
 clock : MechanicalDuration.Recurrence Clock
 preparation : SFT.Host.Canonical.Value
 relaxationObservation : SFT.Host.Canonical.Value

theorem Record.mk.inj {Clock : Type} {first last : SFT.Physics.MechanicalEvents.Event Carrier} {history : SFT.Physics.MechanicalEvents.Path first last} {glassBoundary : noncrystalline (SFT.Physics.QuantityCarrier.Observation.carrier last)} {clock : SFT.Physics.MechanicalDuration.Recurrence Clock} {preparation relaxationObservation : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event Carrier} {history_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {glassBoundary_1 : noncrystalline (SFT.Physics.QuantityCarrier.Observation.carrier last_1)} {clock_1 : SFT.Physics.MechanicalDuration.Recurrence Clock} {preparation_1 relaxationObservation_1 : SFT.Host.Canonical.Value} (h : Record.mk first last history glassBoundary clock preparation relaxationObservation = Record.mk first_1 last_1 history_1 glassBoundary_1 clock_1 preparation_1 relaxationObservation_1) :
    first = first_1 ∧ last = last_1 ∧ history ≍ history_1 ∧ clock = clock_1 ∧ preparation = preparation_1 ∧ relaxationObservation = relaxationObservation_1 := by
  cases h
  exact ⟨rfl, rfl, HEq.rfl, rfl, rfl, rfl⟩

theorem Record.mk.inj_iff {Clock : Type} {first last : SFT.Physics.MechanicalEvents.Event Carrier} {history : SFT.Physics.MechanicalEvents.Path first last} {glassBoundary : noncrystalline (SFT.Physics.QuantityCarrier.Observation.carrier last)} {clock : SFT.Physics.MechanicalDuration.Recurrence Clock} {preparation relaxationObservation : SFT.Host.Canonical.Value} {first_1 last_1 : SFT.Physics.MechanicalEvents.Event Carrier} {history_1 : SFT.Physics.MechanicalEvents.Path first_1 last_1} {glassBoundary_1 : noncrystalline (SFT.Physics.QuantityCarrier.Observation.carrier last_1)} {clock_1 : SFT.Physics.MechanicalDuration.Recurrence Clock} {preparation_1 relaxationObservation_1 : SFT.Host.Canonical.Value} :
    Record.mk first last history glassBoundary clock preparation relaxationObservation = Record.mk first_1 last_1 history_1 glassBoundary_1 clock_1 preparation_1 relaxationObservation_1 ↔ first = first_1 ∧ last = last_1 ∧ history ≍ history_1 ∧ clock = clock_1 ∧ preparation = preparation_1 ∧ relaxationObservation = relaxationObservation_1 := by
  constructor
  · exact Record.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


variable {Clock : Type}

theorem localStructureReturns (c : Carrier) (x : String) (held : x ∈ c.cells.graph.nodes) :
 (c.localRecurrence x).last.carrier = c.word x :=
 (c.localRecurrence x).returnsToCarrier.trans (c.localBound x held)

theorem translationWouldPreserveWord (c : Carrier) (t : CrystallineTranslation c)
 (x : String) (held : x ∈ c.cells.graph.nodes) : c.word (t.translation.shift x) = c.word x := by
 have member : x ∈ t.translation.cells.graph.nodes := t.sameGraph.symm ▸ held
 exact (t.sameWord _).symm.trans ((t.translation.wordRecurs x member).trans (t.sameWord x))

theorem noCrystallineClass (r : Record Clock) (t : CrystallineTranslation r.last.carrier) : False :=
 r.glassBoundary ⟨t⟩

theorem sourceClassExactly (c : Carrier) : noncrystalline c ↔ ∀ t : CrystallineTranslation c, False := by
 constructor
 · intro h t; exact h ⟨t⟩
 · intro h ⟨t⟩; exact h t

def elapsed (r : Record Clock) := MechanicalDuration.elapsed r.history r.clock

def macrostate (r : Record Clock) :=
 (r.last.carrier.cells.classes,r.preparation,r.relaxationObservation,elapsed r)

theorem exactObservationTime (r : Record Clock) (present : 0 < MechanicalEvents.count r.history) :
 MechanicalEvents.count r.history * (MechanicalDuration.positiveRatio r.history r.clock present).denominator =
 (MechanicalDuration.positiveRatio r.history r.clock present).numerator * MechanicalEvents.count r.clock.path :=
 MechanicalDuration.exactRecurrenceRatio r.history r.clock present

theorem allHistoryEvents (r : Record Clock) :
 (MechanicalEvents.events r.history).length = MechanicalEvents.count r.history+1 :=
 MechanicalEvents.completeEventCount r.history

theorem allHistoryActions (r : Record Clock) :
 (MechanicalEvents.changes r.history).map (fun row => (row.sourceIdentity,row.actionRecord)) =
 MechanicalEvents.sourceRecords r.history := MechanicalEvents.allSourceRecordsRetained r.history

theorem completeMacroClass (r : Record Clock) (label : String) (members : List String)
 (held : (label,members) ∈ r.last.carrier.cells.classes) :
 members = CollectiveCoarseGrain.region r.last.carrier.cells label :=
 CollectiveCoarseGrain.everyClassIsCompleteFibre r.last.carrier.cells label members held

def record (r : Record Clock) := (r,macrostate r,MechanicalEvents.events r.history,MechanicalEvents.changes r.history)

theorem wholeInputRetained (r : Record Clock) : (record r).1 = r := rfl

theorem preparationDistinguished (r s : Record Clock) (different : r.preparation ≠ s.preparation) :
 macrostate r ≠ macrostate s := fun equal => different (congrArg (fun x => x.2.1) equal)

theorem relaxationDistinguished (r s : Record Clock)
 (different : r.relaxationObservation ≠ s.relaxationObservation) :
 macrostate r ≠ macrostate s := fun equal => different (congrArg (fun x => x.2.2.1) equal)

def records (rs : List (Record Clock)) := rs.map record

theorem base (r : Record Clock) : records [r] = [record r] := rfl

theorem successor (rs : List (Record Clock)) (r : Record Clock) :
 records (rs++[r]) = records rs++[record r] := SFT.Mathematics.ExactTraceArithmetic.mapAppend _ _ _
end SFT.Materials.GlassOrganization
