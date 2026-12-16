import SFT.Materials.ReciprocalSupport
import SFT.Materials.RotationClosure
namespace SFT.Materials.QuasicrystallineOrder
open ReciprocalSupport RotationTotient SFT.Physics
open SFT.Foundation.CommonRefinement SFT.Foundation.Count.TraceDerivation

-- MATERIALS_OBLIGATIONS[15]: coherent recurrence and retained diffraction
-- across every generated finite depth. Periods below reuse the actual
-- site/word/adjacency translation records of the registered lattice dependency.
-- A family supplies each finite successor; no completed infinite list is used.
-- The word and probe are retained carrier data, not fitted model constants.
set_option genInjectivity false in
structure Organization (Phase : Type) where
 site : Nat → String
 probe : Probe Phase
 orientation : Phase → SFT.Mathematics.FoldScalar.Orientation
 observationBoundary : String
 rotationalOrder : PositiveCount

theorem Organization.mk.inj {Phase : Type} {site : Nat → String} {probe : SFT.Materials.ReciprocalSupport.Probe Phase} {orientation : Phase → SFT.Mathematics.FoldScalar.Orientation} {observationBoundary : String} {rotationalOrder : SFT.Materials.RotationTotient.PositiveCount} {site_1 : Nat → String} {probe_1 : SFT.Materials.ReciprocalSupport.Probe Phase} {orientation_1 : Phase → SFT.Mathematics.FoldScalar.Orientation} {observationBoundary_1 : String} {rotationalOrder_1 : SFT.Materials.RotationTotient.PositiveCount} (h : Organization.mk site probe orientation observationBoundary rotationalOrder = Organization.mk site_1 probe_1 orientation_1 observationBoundary_1 rotationalOrder_1) :
    site = site_1 ∧ probe = probe_1 ∧ orientation = orientation_1 ∧ observationBoundary = observationBoundary_1 ∧ rotationalOrder = rotationalOrder_1 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Organization.mk.inj_iff {Phase : Type} {site : Nat → String} {probe : SFT.Materials.ReciprocalSupport.Probe Phase} {orientation : Phase → SFT.Mathematics.FoldScalar.Orientation} {observationBoundary : String} {rotationalOrder : SFT.Materials.RotationTotient.PositiveCount} {site_1 : Nat → String} {probe_1 : SFT.Materials.ReciprocalSupport.Probe Phase} {orientation_1 : Phase → SFT.Mathematics.FoldScalar.Orientation} {observationBoundary_1 : String} {rotationalOrder_1 : SFT.Materials.RotationTotient.PositiveCount} :
    Organization.mk site probe orientation observationBoundary rotationalOrder = Organization.mk site_1 probe_1 orientation_1 observationBoundary_1 rotationalOrder_1 ↔ site = site_1 ∧ probe = probe_1 ∧ orientation = orientation_1 ∧ observationBoundary = observationBoundary_1 ∧ rotationalOrder = rotationalOrder_1 := by
  constructor
  · exact Organization.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


variable {Phase : Type}
def laterSites (o : Organization Phase) : Nat → List String
 | 0 => []
 | n+1 => laterSites o n ++ [o.site (n+1)]
def sites (o : Organization Phase) (n : Nat) : List String := o.site 0 :: laterSites o n

def coherentRecurrence (o : Organization Phase) : Prop :=
 ∀ n, completeReturn o.probe (sites o n)
-- The material word and adjacency remain attached to the complete site carrier.
set_option genInjectivity false in
structure MaterialFamily (Phase : Type) extends Organization Phase where
 word : String → List String
 network : Nat → CollectiveCoarseGrain.NetworkObservation
 completeSites : ∀ n, (network n).graph.nodes = sites toOrganization n

theorem MaterialFamily.mk.inj {Phase : Type} {toOrganization : Organization Phase} {word : String → List String} {network : Nat → SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {completeSites : ∀ (n : Nat), SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (network n)) = sites toOrganization n} {toOrganization_1 : Organization Phase} {word_1 : String → List String} {network_1 : Nat → SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {completeSites_1 : ∀ (n : Nat), SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (network_1 n)) = sites toOrganization_1 n} (h : MaterialFamily.mk toOrganization word network completeSites = MaterialFamily.mk toOrganization_1 word_1 network_1 completeSites_1) :
    toOrganization = toOrganization_1 ∧ word = word_1 ∧ network = network_1 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem MaterialFamily.mk.inj_iff {Phase : Type} {toOrganization : Organization Phase} {word : String → List String} {network : Nat → SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {completeSites : ∀ (n : Nat), SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (network n)) = sites toOrganization n} {toOrganization_1 : Organization Phase} {word_1 : String → List String} {network_1 : Nat → SFT.Physics.CollectiveCoarseGrain.NetworkObservation} {completeSites_1 : ∀ (n : Nat), SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (network_1 n)) = sites toOrganization_1 n} :
    MaterialFamily.mk toOrganization word network completeSites = MaterialFamily.mk toOrganization_1 word_1 network_1 completeSites_1 ↔ toOrganization = toOrganization_1 ∧ word = word_1 ∧ network = network_1 := by
  constructor
  · exact MaterialFamily.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


-- A period uses one held translation action at every finite depth. Each
-- component is the original lattice translation, including word and adjacency
-- recurrence. Structural identity is excluded by a moved held site.
set_option genInjectivity false in
structure TranslationPeriod (o : MaterialFamily Phase) where
 shift : String → String
 translation : Nat → Lattice.Record
 sameGraph : ∀ n, (translation n).cells.graph = (o.network n).graph
 sameWord : ∀ n site, (translation n).word site = o.word site
 sameShift : ∀ n site, (translation n).shift site = shift site
 nontrivial : ∃ n site, site ∈ (o.network n).graph.nodes ∧ shift site ≠ site

theorem TranslationPeriod.mk.inj {Phase : Type} {o : MaterialFamily Phase} {shift : String → String} {translation : Nat → SFT.Materials.Lattice.Record} {sameGraph : ∀ (n : Nat), SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (translation n)) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)} {sameWord : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.word (translation n) site = MaterialFamily.word o site} {sameShift : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.shift (translation n) site = shift site} {nontrivial : ∃ n site, site ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)) ∧ shift site ≠ site} {shift_1 : String → String} {translation_1 : Nat → SFT.Materials.Lattice.Record} {sameGraph_1 : ∀ (n : Nat), SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (translation_1 n)) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)} {sameWord_1 : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.word (translation_1 n) site = MaterialFamily.word o site} {sameShift_1 : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.shift (translation_1 n) site = shift_1 site} {nontrivial_1 : ∃ n site, site ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)) ∧ shift_1 site ≠ site} (h : TranslationPeriod.mk shift translation sameGraph sameWord sameShift nontrivial = TranslationPeriod.mk shift_1 translation_1 sameGraph_1 sameWord_1 sameShift_1 nontrivial_1) :
    shift = shift_1 ∧ translation = translation_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem TranslationPeriod.mk.inj_iff {Phase : Type} {o : MaterialFamily Phase} {shift : String → String} {translation : Nat → SFT.Materials.Lattice.Record} {sameGraph : ∀ (n : Nat), SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (translation n)) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)} {sameWord : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.word (translation n) site = MaterialFamily.word o site} {sameShift : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.shift (translation n) site = shift site} {nontrivial : ∃ n site, site ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)) ∧ shift site ≠ site} {shift_1 : String → String} {translation_1 : Nat → SFT.Materials.Lattice.Record} {sameGraph_1 : ∀ (n : Nat), SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (SFT.Physics.CollectiveLattice.Translation.cells (translation_1 n)) = SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)} {sameWord_1 : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.word (translation_1 n) site = MaterialFamily.word o site} {sameShift_1 : ∀ (n : Nat) (site : String), SFT.Physics.CollectiveLattice.Translation.shift (translation_1 n) site = shift_1 site} {nontrivial_1 : ∃ n site, site ∈ SFT.Mathematics.GraphOperations.GeneratedGraph.nodes (SFT.Physics.CollectiveCoarseGrain.NetworkObservation.graph (MaterialFamily.network o n)) ∧ shift_1 site ≠ site} :
    TranslationPeriod.mk shift translation sameGraph sameWord sameShift nontrivial = TranslationPeriod.mk shift_1 translation_1 sameGraph_1 sameWord_1 sameShift_1 nontrivial_1 ↔ shift = shift_1 ∧ translation = translation_1 := by
  constructor
  · exact TranslationPeriod.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def noFiniteTranslation (o : MaterialFamily Phase) : Prop :=
 ¬ Nonempty (TranslationPeriod o)
def quasicrystalline (o : MaterialFamily Phase) : Prop :=
 coherentRecurrence o.toOrganization ∧ noFiniteTranslation o

theorem periodRetainsEveryGeneratedWord (o : MaterialFamily Phase)
 (period : TranslationPeriod o) (n repeats : Nat) (site : String)
 (held : site ∈ (o.network n).graph.nodes) :
 o.word (Lattice.translate (period.translation n) repeats site) = o.word site := by
 have supported : site ∈ (period.translation n).cells.graph.nodes := by
   rw [period.sameGraph]; exact held
 exact (period.sameWord n _).symm.trans
   ((Lattice.everyLocalWordRecurs _ repeats site supported).trans (period.sameWord n site))

theorem periodRetainsEveryGeneratedAdjacency (o : MaterialFamily Phase)
 (period : TranslationPeriod o) (n repeats : Nat) (a b : String)
 (ha : a ∈ (o.network n).graph.nodes) (hb : b ∈ (o.network n).graph.nodes) :
 (Lattice.translate (period.translation n) repeats a,
  Lattice.translate (period.translation n) repeats b) ∈ (o.network n).graph.edges ↔
 (a,b) ∈ (o.network n).graph.edges := by
 have ga : a ∈ (period.translation n).cells.graph.nodes := by rw [period.sameGraph]; exact ha
 have gb : b ∈ (period.translation n).cells.graph.nodes := by rw [period.sameGraph]; exact hb
 have h := Lattice.everyAdjacencyRecurs (period.translation n) repeats a b ga gb
 rw [period.sameGraph] at h
 exact h

theorem periodActionAtEveryDepth (o : MaterialFamily Phase) (period : TranslationPeriod o)
 (n : Nat) (site : String) : Lattice.translate (period.translation n) 1 site = period.shift site :=
 period.sameShift n site

theorem noPeriodExactly (o : MaterialFamily Phase) :
 noFiniteTranslation o ↔ ∀ period : TranslationPeriod o, False := by
 constructor
 · intro h period; exact h ⟨period⟩
 · intro h ⟨period⟩; exact h period

theorem siteSuccessor (o : Organization Phase) (n : Nat) :
 sites o (n+1)=sites o n ++ [o.site (n+1)] := rfl

theorem finiteCarrierCount (o : Organization Phase) (n : Nat) : (sites o n).length=n+1 := by
 have later : ∀ k, (laterSites o k).length=k := by
   intro k; induction k with
   | zero => rfl
   | succ k ih =>
     unfold laterSites
     rw [appendLength,ih]
     rfl
 change (laterSites o n).length+1=n+1
 rw [later]

theorem appendedSiteHeld (o : Organization Phase) (n : Nat) : o.site n ∈ sites o n := by
 cases n with
 | zero => exact .head _
 | succ n =>
   rw [siteSuccessor]
   exact memAppendRight _ _ _ (.head _)

theorem recurrentExactlyEverySite (o : Organization Phase) :
 coherentRecurrence o ↔ ∀ n, returnsAt o.probe (o.site n) := by
 constructor
 · intro h n; exact h n _ (appendedSiteHeld o n)
 · intro h n
   induction n with
   | zero =>
     intro site held
     cases held with
     | head => exact h 0
     | tail _ impossible => cases impossible
   | succ n ih =>
     rw [siteSuccessor]
     exact (successorReturnExactly o.probe (sites o n) (o.site (n+1))).mpr ⟨ih,h (n+1)⟩

theorem coherentPeakEveryDepth (o : Organization Phase) (held : coherentRecurrence o) (n : Nat) :
 mergedObservation o.probe o.orientation (sites o n) ≠ .emptyOne :=
 coherentPeakPresent o.probe o.orientation (o.site 0) (laterSites o n) (held n)

theorem exactMergedSupportEveryDepth (o : Organization Phase) (held : coherentRecurrence o) (n : Nat) :
 mergedObservation o.probe o.orientation (sites o n) =
 .positive (o.orientation o.probe.source.carrier)
   (coherentMagnitude o.probe (o.site 0) (laterSites o n)) :=
 completeCoherentMerge o.probe o.orientation (o.site 0) (laterSites o n) (held n)

theorem completeProbeTraceCount (o : Organization Phase) (n : Nat) :
 (completePaths o.probe (sites o n)).length=n+1 :=
 (completePathCount _ _).trans (finiteCarrierCount o n)

theorem successorPreservesPaths (o : Organization Phase) (n : Nat) :
 completePaths o.probe (sites o (n+1)) = completePaths o.probe (sites o n) ++
 [(o.site (n+1),MechanicalEvents.changes (o.probe.path (o.site (n+1))))] := by
 rw [siteSuccessor]
 exact earlierPathsRetained _ _ _

theorem sourceCharacterization (o : MaterialFamily Phase) :
 quasicrystalline o ↔
 (∀ n, returnsAt o.probe (o.site n)) ∧ (∀ period : TranslationPeriod o, False) := by
 constructor
 · intro h
   exact ⟨(recurrentExactlyEverySite o.toOrganization).mp h.1,(noPeriodExactly o).mp h.2⟩
 · intro h
   exact ⟨(recurrentExactlyEverySite o.toOrganization).mpr h.1,(noPeriodExactly o).mpr h.2⟩

theorem quasicrystalHasCoherentPeaks (o : MaterialFamily Phase) (held : quasicrystalline o) (n : Nat) :
 mergedObservation o.probe o.orientation (sites o.toOrganization n) ≠ .emptyOne :=
 coherentPeakEveryDepth o.toOrganization held.1 n

-- The periodic-lattice restriction is reused exactly; no replacement angular
-- rule is imposed on the aperiodic carrier.
theorem fivefoldOutsidePeriodicClosure (order : PositiveCount) (fivefold : order.val=5) :
 crystallographicRotationAdmitted order = false := by
 obtain ⟨n,h⟩ := order
 change n=5 at fivefold
 cases fivefold
 exact RotationClosure.fiveExcluded

end SFT.Materials.QuasicrystallineOrder
