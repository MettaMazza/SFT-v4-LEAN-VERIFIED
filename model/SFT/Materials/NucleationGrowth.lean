import SFT.Materials.NucleationCritical
namespace SFT.Materials.NucleationGrowth
open NucleationBoundary
open SFT.Foundation.Count.TraceDerivation SFT.Foundation.CommonRefinement

set_option genInjectivity false in
structure Step (prior next : Cluster) where
 cell : String
 fresh : cell ∉ prior.cells
 appended : next.cells=prior.cells++[cell]
 samePhase : next.phase=prior.phase
 sameCondition : next.condition=prior.condition
 compatible : persists next=true
 transfer : SFT.Physics.MechanicalConservation.Transfer String String
 arrived : transfer.destination=cell

theorem Step.mk.inj {prior next : SFT.Materials.NucleationBoundary.Cluster} {cell : String} {fresh : ¬cell ∈ SFT.Materials.NucleationBoundary.Cluster.cells prior} {appended : SFT.Materials.NucleationBoundary.Cluster.cells next = SFT.Materials.NucleationBoundary.Cluster.cells prior ++ [cell]} {samePhase : SFT.Materials.NucleationBoundary.Cluster.phase next = SFT.Materials.NucleationBoundary.Cluster.phase prior} {sameCondition : SFT.Materials.NucleationBoundary.Cluster.condition next = SFT.Materials.NucleationBoundary.Cluster.condition prior} {compatible : SFT.Materials.NucleationBoundary.persists next = Bool.true} {transfer : SFT.Physics.MechanicalConservation.Transfer String String} {arrived : SFT.Physics.MechanicalConservation.Transfer.destination transfer = cell} {cell_1 : String} {fresh_1 : ¬cell_1 ∈ SFT.Materials.NucleationBoundary.Cluster.cells prior} {appended_1 : SFT.Materials.NucleationBoundary.Cluster.cells next = SFT.Materials.NucleationBoundary.Cluster.cells prior ++ [cell_1]} {samePhase_1 : SFT.Materials.NucleationBoundary.Cluster.phase next = SFT.Materials.NucleationBoundary.Cluster.phase prior} {sameCondition_1 : SFT.Materials.NucleationBoundary.Cluster.condition next = SFT.Materials.NucleationBoundary.Cluster.condition prior} {compatible_1 : SFT.Materials.NucleationBoundary.persists next = Bool.true} {transfer_1 : SFT.Physics.MechanicalConservation.Transfer String String} {arrived_1 : SFT.Physics.MechanicalConservation.Transfer.destination transfer_1 = cell_1} (h : Step.mk cell fresh appended samePhase sameCondition compatible transfer arrived = Step.mk cell_1 fresh_1 appended_1 samePhase_1 sameCondition_1 compatible_1 transfer_1 arrived_1) :
    cell = cell_1 ∧ transfer = transfer_1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Step.mk.inj_iff {prior next : SFT.Materials.NucleationBoundary.Cluster} {cell : String} {fresh : ¬cell ∈ SFT.Materials.NucleationBoundary.Cluster.cells prior} {appended : SFT.Materials.NucleationBoundary.Cluster.cells next = SFT.Materials.NucleationBoundary.Cluster.cells prior ++ [cell]} {samePhase : SFT.Materials.NucleationBoundary.Cluster.phase next = SFT.Materials.NucleationBoundary.Cluster.phase prior} {sameCondition : SFT.Materials.NucleationBoundary.Cluster.condition next = SFT.Materials.NucleationBoundary.Cluster.condition prior} {compatible : SFT.Materials.NucleationBoundary.persists next = Bool.true} {transfer : SFT.Physics.MechanicalConservation.Transfer String String} {arrived : SFT.Physics.MechanicalConservation.Transfer.destination transfer = cell} {cell_1 : String} {fresh_1 : ¬cell_1 ∈ SFT.Materials.NucleationBoundary.Cluster.cells prior} {appended_1 : SFT.Materials.NucleationBoundary.Cluster.cells next = SFT.Materials.NucleationBoundary.Cluster.cells prior ++ [cell_1]} {samePhase_1 : SFT.Materials.NucleationBoundary.Cluster.phase next = SFT.Materials.NucleationBoundary.Cluster.phase prior} {sameCondition_1 : SFT.Materials.NucleationBoundary.Cluster.condition next = SFT.Materials.NucleationBoundary.Cluster.condition prior} {compatible_1 : SFT.Materials.NucleationBoundary.persists next = Bool.true} {transfer_1 : SFT.Physics.MechanicalConservation.Transfer String String} {arrived_1 : SFT.Physics.MechanicalConservation.Transfer.destination transfer_1 = cell_1} :
    Step.mk cell fresh appended samePhase sameCondition compatible transfer arrived = Step.mk cell_1 fresh_1 appended_1 samePhase_1 sameCondition_1 compatible_1 transfer_1 arrived_1 ↔ cell = cell_1 ∧ transfer = transfer_1 := by
  constructor
  · exact Step.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


theorem retainedPriorCells {prior next : Cluster} (step : Step prior next)
 (cell : String) (held : cell∈prior.cells) : cell∈next.cells :=
 step.appended.symm ▸ memAppendLeft cell prior.cells [step.cell] held

theorem oneCellAdded {prior next : Cluster} (step : Step prior next) : next.cells.length=prior.cells.length+1 := by
 rw [step.appended,appendLength]
 rfl

set_option genInjectivity false in
inductive History : Cluster → Cluster → Type where
 | initial (cluster : Cluster) : History cluster cluster
 | append {start prior next : Cluster} (history : History start prior) (step : Step prior next) : History start next

theorem History.append.inj {start prior next : SFT.Materials.NucleationBoundary.Cluster} {history : History start prior} {step : Step prior next} {prior_1 : SFT.Materials.NucleationBoundary.Cluster} {history_1 : History start prior_1} {step_1 : Step prior_1 next} (h : History.append history step = History.append history_1 step_1) :
    prior = prior_1 ∧ history ≍ history_1 ∧ step ≍ step_1 := by
  cases h
  exact ⟨rfl, HEq.rfl, HEq.rfl⟩

theorem History.append.inj_iff {start prior next : SFT.Materials.NucleationBoundary.Cluster} {history : History start prior} {step : Step prior next} {prior_1 : SFT.Materials.NucleationBoundary.Cluster} {history_1 : History start prior_1} {step_1 : Step prior_1 next} :
    History.append history step = History.append history_1 step_1 ↔ prior = prior_1 ∧ history ≍ history_1 ∧ step ≍ step_1 := by
  constructor
  · exact History.append.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def clusters {start : Cluster} : {finish : Cluster} → History start finish → List Cluster
 | _, .initial _ => [start]
 | next, .append history _ => clusters history++[next]

def transfers {start finish : Cluster} : History start finish → List (SFT.Physics.MechanicalConservation.Transfer String String)
 | .initial _ => []
 | .append history step => transfers history++[step.transfer]

theorem phaseRetained {start finish : Cluster} (history : History start finish) : finish.phase=start.phase := by
 induction history with
 | initial => rfl
 | append history step ih => exact step.samePhase.trans ih

theorem conditionRetained {start finish : Cluster} (history : History start finish) : finish.condition=start.condition := by
 induction history with
 | initial => rfl
 | append history step ih => exact step.sameCondition.trans ih

theorem initialCellsRetained {start finish : Cluster} (history : History start finish) (cell : String)
 (held : cell∈start.cells) : cell∈finish.cells := by
 induction history with
 | initial => exact held
 | append history step ih => exact retainedPriorCells step cell ih

theorem recurrenceRetained {start finish : Cluster} (history : History start finish) (initial : persists start=true) :
 persists finish=true := by
 cases history with
 | initial => exact initial
 | append history step => exact step.compatible

theorem exactGrowthCount {start finish : Cluster} (history : History start finish) :
 finish.cells.length=start.cells.length+(transfers history).length := by
 induction history with
 | initial => rfl
 | append history step ih =>
   rw [oneCellAdded step,ih]
   change _ = start.cells.length+(transfers history++[step.transfer]).length
   rw [appendLength]
   rfl

theorem historyLength {start finish : Cluster} (history : History start finish) :
 (clusters history).length=(transfers history).length+1 := by
 induction history with
 | initial => rfl
 | append history step ih =>
   change (clusters history++[_]).length=(transfers history++[step.transfer]).length+1
   rw [appendLength,appendLength,ih]
   rfl

theorem previousClusterRetained {start prior next : Cluster} (history : History start prior) (step : Step prior next)
 (cluster : Cluster) (held : cluster∈clusters history) : cluster∈clusters (.append history step) :=
 memAppendLeft _ _ _ held

theorem completeGrowthTransfersPaired {start finish : Cluster} (history : History start finish) :
 SFT.Physics.MechanicalConservation.outgoingSupport (transfers history)=
 SFT.Physics.MechanicalConservation.incomingSupport (transfers history) :=
 SFT.Physics.MechanicalConservation.completeConservation _

def provenance {start finish : Cluster} (history : History start finish) :=
 ((clusters history).map Cluster.provenance,
 (transfers history).map (fun t => (t.sourceIdentity,t.actionRecord)))

theorem everyTransferProvenanceRetained {start finish : Cluster} (history : History start finish)
 (transfer : SFT.Physics.MechanicalConservation.Transfer String String) (held : transfer∈transfers history) :
 (transfer.sourceIdentity,transfer.actionRecord)∈(provenance history).2 := memMap _ _ _ held
end SFT.Materials.NucleationGrowth
