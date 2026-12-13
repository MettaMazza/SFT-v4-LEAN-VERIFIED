import SFT.Host.Canonical
import SFT.Biology.ProteinFold
import SFT.Biology.Fixation
import SFT.Computation.OptimizationTrace
namespace SFT.CrossBranchSynthesis.CommonDescentIdentity
open SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
def trace : List Nat := [4,3,2,1]
def strictlyDescending : Bool := (List.range (trace.length-1)).all
 (fun i => (trace.drop i).headD 0 > (trace.drop (i+1)).headD 0)
def terminal : Nat := trace.getLast (by decide)
def domainDynamicsIdentical : Bool := false
def orderCheck : Bool := strictlyDescending && terminal == 1
def typesCheck : Bool := !domainDynamicsIdentical
def record : Canonical.Value := .object [
 ("trace",.array (trace.map fun n => .integer (.ofNat n))),
 ("strictly_descending",.boolean strictlyDescending),
 ("terminal",.integer (.ofNat terminal)),
 ("domain_dynamics_identical",.boolean domainDynamicsIdentical)]
theorem originalOrderWitness : orderCheck=true := rfl
theorem originalTypesWitness : typesCheck=true := rfl
theorem originalSteps : ((trace.drop 0).headD 0 > (trace.drop 1).headD 0) ∧ ((trace.drop 1).headD 0 > (trace.drop 2).headD 0) ∧ ((trace.drop 2).headD 0 > (trace.drop 3).headD 0) := by decide
theorem exactTerminal : terminal=1 := rfl
theorem allVisitedRanks : trace.length=4 := rfl
theorem retainedProteinRelation : SFT.Biology.ProteinFold.original.relation="transition-to-recurrent-structure-class" := rfl
theorem retainedFixationRelation : SFT.Biology.Fixation.original.relation="variant-count-to-population-count" := rfl
theorem retainedOptimizationClass (preferred : SFT.Mathematics.OptimizationSelection.Preference)
 (feasible : List String) (candidate : String) :
 candidate ∈ SFT.Computation.OptimizationTrace.scan preferred [] feasible ↔
 candidate ∈ feasible ∧ ∀ better, ¬ (better,candidate) ∈ preferred :=
 SFT.Computation.OptimizationTrace.survivorCertificate preferred feasible candidate
end SFT.CrossBranchSynthesis.CommonDescentIdentity
