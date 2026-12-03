import SFT.Physics.TeslaResonantTransfer
namespace SFT.Physics.TeslaResonantTransferEntryWitnesses
open TeslaResonantTransfer
structure Witness where
 name : String
 statement : String
 passed : Bool
def reachCheck : Bool := match connectedPathReach (.integer 7) with
 | .error _=>false
 | .ok cells=>cells==[1,2,3,4,5,6,7]
def ledgerACheck : Bool :=
 let q:=(ledger half third sixth).reconstructed
 q.numerator==1 && q.denominator==1
def ledgerBCheck : Bool :=
 let q:=(ledger quarter half quarter).reconstructed
 q.numerator==1 && q.denominator==1
def witnesses : List Witness := [⟨"connected-reach","Seven connected cells are all reached in seven ordered acts.",reachCheck⟩,⟨"ledger-a","One exact positive partition reconstructs its input.",ledgerACheck⟩,⟨"ledger-b","A distinct exact positive partition also reconstructs its input, proving no efficiency was selected.",ledgerBCheck⟩]
theorem reachPassed : reachCheck=true := rfl
theorem ledgerAPassed : ledgerACheck=true := rfl
theorem ledgerBPassed : ledgerBCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TeslaResonantTransferEntryWitnesses
