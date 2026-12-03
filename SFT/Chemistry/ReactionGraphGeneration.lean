import SFT.Chemistry.ReactionNetwork
import SFT.Chemistry.ReactionFamily
namespace SFT.Chemistry.ReactionGraphGeneration
open SFT.Mathematics.GraphOperations SFT.Mathematics.DiscreteObjects
-- Source COMP007 reuses the registered complete reaction-network incidence
-- and organic-family derivations. Enumerate the held terminal support exactly.
def generatedProducts (network : ReactionNetwork.Network) (origin : String) : List String :=
 (ReactionNetwork.graph network).nodes.filter (reachable (ReactionNetwork.graph network) origin)
theorem generatedProductExact (network : ReactionNetwork.Network) (origin target : String) :
 target∈generatedProducts network origin ↔ target∈(ReactionNetwork.graph network).nodes ∧ PathWitness (ReactionNetwork.graph network) origin target := by
 constructor
 · intro h
   have p:=(filterMemberIff _ _ _).mp h
   exact ⟨p.1,(ReactionNetwork.completePathsExactly network origin target).mp p.2⟩
 · intro h
   exact (filterMemberIff _ _ _).mpr
    ⟨h.1,(ReactionNetwork.completePathsExactly network origin target).mpr h.2⟩
theorem transitionsSourceBound (network : ReactionNetwork.Network) (a b : String) :
 (a,b)∈(ReactionNetwork.graph network).edges ↔ ∃ r, r∈network.steps ∧ a∈r.trace.raw.reactants ∧ b∈r.trace.raw.products :=
 ReactionNetwork.allIncidencesSourceBound network a b
theorem generatedCarrierConservation (network : ReactionNetwork.Network) (test : ReactionNetwork.HeldLabel → Bool) :
 SFT.Physics.MatterConservedLabels.inputCount test (ReactionNetwork.flows network.steps)=
 SFT.Physics.MatterConservedLabels.outputCount test (ReactionNetwork.flows network.steps) :=
 ReactionNetwork.allCarriersBalanced network test
theorem extensionRetainsProducts (e : ReactionNetwork.Extension) (origin target : String)
 (held : target∈generatedProducts e.prior origin) : target∈generatedProducts e.following origin := by
 have h:=(generatedProductExact e.prior origin target).mp held
 exact (generatedProductExact e.following origin target).mpr
  ⟨e.retainedSpecies target h.1,ReactionNetwork.allPriorPathsRetained e origin target h.2⟩
theorem completeBondChangeTrace (m : ReactionFamily.Map) :
 ReactionFamily.pattern m=ReactionFamily.sourceChanges m.reaction := ReactionFamily.patternBoundToGeneratedChanges m
theorem changedRowsExactly (m : ReactionFamily.Map) (row : ReactionFamily.BondRow) :
 row∈ReactionFamily.pattern m ↔ row∈m.completeRows ∧ row.before≠row.after :=
 ReactionFamily.minimalExactlyChanged m.completeRows row
theorem mechanismRecordSeparate (m : ReactionFamily.Map) (record : SFT.Host.Canonical.Value) :
 ReactionFamily.pattern (ReactionFamily.changeMechanism m record)=ReactionFamily.pattern m := rfl
end SFT.Chemistry.ReactionGraphGeneration
