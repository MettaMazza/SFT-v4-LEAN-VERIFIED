import SFT.Physics.NewSectorBeta
import SFT.Physics.NoExtraSectorBoundary
import SFT.Physics.SmithionSearchSignatures
namespace SFT.Physics.NewSectorObservationWitnesses
structure Witness where
 name : String
 statement : String
 passed : Bool
def phenotypesCheck : Bool := match NewSectorPhenotype.phenotype .penta with
 | .error _=>false
 | .ok a=>match NewSectorPhenotype.phenotype .hepta with
  | .error _=>false
  | .ok b=>(a.mediators,b.mediators,a.confinementPairCount,b.confinementPairCount)==(24,48,2,3)
def slopesCheck : Bool := match NewSectorBeta.sectorBetaSlope (.integer 5) with
 | .error _=>false
 | .ok a=>match NewSectorBeta.sectorBetaSlope (.integer 7) with
  | .error _=>false
  | .ok b=>a==LeptonIntervals.normalize 4 1 (by decide) && b==LeptonIntervals.normalize 6 1 (by decide)
def censusCheck : Bool := CategoryCleanParticleCensus.categoryCleanParticleCensus.categoryCleanTotal==110
def boundaryCheck : Bool := NoExtraSectorBoundary.noExtraBoundary.firstExcludedPrime==11 && NoExtraSectorBoundary.noExtraBoundary.outsideListFalsifiers.length==5
def signaturesCheck : Bool := match SmithionSearchSignatures.smithionSearchSignatures with
 | .ok xs => (xs.map fun (_,s)=>s.confiningJetCarriers)==[24,48]
 | .error _=>false
def witnesses : List Witness := [⟨"phenotypes","Penta/hepta mediator and pair counts remain exact.",phenotypesCheck⟩,⟨"slopes","The two independently sealed slopes remain four and six.",slopesCheck⟩,⟨"census","The category-clean census totals 110.",censusCheck⟩,⟨"boundary","Prime eleven and all five outside-list falsifiers remain held.",boundaryCheck⟩,⟨"signatures","The two confining jet classes retain 24 and 48 carriers.",signaturesCheck⟩]
theorem phenotypesCheckPassed : phenotypesCheck=true := rfl
theorem slopesCheckPassed : slopesCheck=true := rfl
theorem censusCheckPassed : censusCheck=true := rfl
theorem boundaryCheckPassed : boundaryCheck=true := rfl
theorem signaturesCheckPassed : signaturesCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.NewSectorObservationWitnesses
