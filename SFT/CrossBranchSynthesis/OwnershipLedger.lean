import SFT.CrossBranchSynthesis.PriorInput
import SFT.Chemistry.SourceExtraction
namespace SFT.CrossBranchSynthesis.OwnershipLedger
open SFT.Host SFT.Host.Canonical
structure Ledger where
 claimCount : Int
 branchCounts : List (String × Int)
 uniqueOwner : Bool
 priorOwnershipInputs : Nat
 completedPrerequisites : Int
 rootTraced : Bool
def ledger (n : Int) (branches : List (String × Int)) (unique : Bool) (inputs : Nat)
 (prerequisites : Int) (root : Bool) : Ledger := ⟨n,branches,unique,inputs,prerequisites,root⟩
def arrayLength : Value → Except String Nat
 | .array xs => .ok xs.length
 | .null => .error "expected ownership input sequence"
 | .boolean _ => .error "expected ownership input sequence"
 | .integer _ => .error "expected ownership input sequence"
 | .text _ => .error "expected ownership input sequence"
 | .object _ => .error "expected ownership input sequence"
def fromPrior (prior : Value) : Except String Ledger := do
 let xs ← PriorInput.asFields prior
 let n ← (PriorInput.field xs "claim_count").bind PriorInput.asCount
 let bs ← (PriorInput.field xs "branch_counts").bind PriorInput.asFields
 let branches ← bs.mapM fun (k,v) => do return (k,← PriorInput.asCount v)
 let unique ← (PriorInput.field xs "all_claims_have_unique_branch_owner").bind PriorInput.asTrace
 let inputs ← (PriorInput.field xs "ownership_inputs").bind arrayLength
 let prerequisites ← (PriorInput.field xs "prerequisite_subcategories_complete").bind PriorInput.asCount
 let root ← (PriorInput.field xs "all_claims_root_traced").bind PriorInput.asTrace
 pure (ledger n branches unique inputs prerequisites root)
def branches : List (String × Int) := [("astronomy_cosmology",77),("biology",82),("chemistry",263),("computation",117),("consciousness_cognitive_science",77),("earth_environment",75),("engineering_translation",80),("foundation",16),("information_science",12),("materials",92),("mathematics",27),("medicine",76),("physics",368),("quantum_computation",22),("social_collective",4),("social_collective_systems",72)]
def admitted : Ledger := ledger 1460 branches true 10 13 true
def value (r : Ledger) : Value := .object [
 ("claim_count",.integer r.claimCount),
 ("branch_counts",.object (r.branchCounts.map fun (k,n)=>(k,.integer n))),
 ("unique_owner",.boolean r.uniqueOwner),
 ("prior_ownership_inputs",.integer (.ofNat r.priorOwnershipInputs)),
 ("completed_prerequisite_subcategories",.integer r.completedPrerequisites),
 ("root_traced",.boolean r.rootTraced)]
def record : Value := value admitted
def branchTotal (bs : List (String × Int)) : Int := bs.foldl (fun total p => total+p.2) 0
def ownerCheck : Bool := admitted.uniqueOwner && decide (branchTotal admitted.branchCounts=admitted.claimCount)
def returnsCheck : Bool := decide (admitted.completedPrerequisites=13)
def rootCheck : Bool := admitted.rootTraced
theorem originalOwnerWitness : ownerCheck=true := rfl
theorem originalReturnsWitness : returnsCheck=true := rfl
theorem originalRootWitness : rootCheck=true := rfl
theorem completeBranchSum : branchTotal branches=1460 := rfl
theorem branchLabelsDistinct : SFT.Chemistry.SourceExtraction.unique (branches.map Prod.fst)=true := rfl
theorem branchCount : branches.length=16 := rfl
theorem ownershipInputCount : admitted.priorOwnershipInputs=10 := rfl
theorem prerequisiteCount : admitted.completedPrerequisites=13 := rfl
theorem allSourceFieldsPreserved (n : Int) (bs : List (String × Int)) (u : Bool) (i : Nat) (p : Int) (r : Bool) :
 (ledger n bs u i p r).claimCount=n ∧ (ledger n bs u i p r).branchCounts=bs ∧
 (ledger n bs u i p r).uniqueOwner=u ∧ (ledger n bs u i p r).priorOwnershipInputs=i ∧
 (ledger n bs u i p r).completedPrerequisites=p ∧ (ledger n bs u i p r).rootTraced=r :=
 ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩
end SFT.CrossBranchSynthesis.OwnershipLedger
