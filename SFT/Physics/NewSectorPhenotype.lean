import SFT.Physics.InteractionUnification
import SFT.Physics.StrongCarrierMasslessConfinedGeneral
namespace SFT.Physics.NewSectorPhenotype
open LeptonIntervals GeneratorOperations VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 10000000
inductive NewSector where
 | penta | hepta
 deriving DecidableEq
def number : NewSector → Nat
 | .penta => 5
 | .hepta => 7
def positive (p : NewSector) : 0<number p := by cases p <;> decide
def admit : CountInput → Except String NewSector
 | .boolean _ => .error "the new-sector phenotype boundary contains exactly penta and hepta"
 | .integer (.negSucc _) => .error "the new-sector phenotype boundary contains exactly penta and hepta"
 | .integer (.ofNat n) =>
   if n==5 then .ok .penta else if n==7 then .ok .hepta else
    .error "the new-sector phenotype boundary contains exactly penta and hepta"
def fraction (n : Nat) (p : NewSector) : Rat := normalize (.ofNat n) (number p) (positive p)
def one : Rat := normalize 1 1 (by decide)
def half : Rat := normalize 1 2 (by decide)
def pairs (p : NewSector) : List (Rat×Rat) :=
 (List.range ((number p-1)/2)).map fun i=>(fraction (i+1) p,fraction (number p-(i+1)) p)
structure Phenotype where
 sector : Nat
 shortfall : Rat
 coupling : Rat
 colours : Nat
 mediators : Nat
 confinementPairs : List (Rat×Rat)
 confinementPairCount : Nat
 betaSlope : Rat
 carrierMassRecord : String
 carrierSpeed : Rat
 fluxTubeWidth : Rat
 tubeClosesTo : Rat
 neutralCompleteFibre : Rat
 neutralPairs : List Rat
def phenotype (p : NewSector) : Except String Phenotype := do
 let shortfall:=fraction 1 p
 let coupling:=subtract one shortfall
 let paired:=pairs p
 let beta ← LeptonRatios.divide coupling shortfall
 pure ⟨number p,shortfall,coupling,number p,number p*number p-1,paired,paired.length,beta,
  "empty-One",one,half,add half half,multiply shortfall (normalize (.ofNat (number p)) 1 (by decide)),paired.map fun (a,b)=>add a b⟩
def sectorPhenotype (input : CountInput) : Except String Phenotype := do
 let p ← admit input
 phenotype p
theorem pentaAdmitted : admit (.integer 5)=.ok .penta := rfl
theorem heptaAdmitted : admit (.integer 7)=.ok .hepta := rfl
theorem booleanRejected (b : Bool) : admit (.boolean b)=.error "the new-sector phenotype boundary contains exactly penta and hepta" := rfl
theorem completePairs : pairs .penta=[(normalize 1 5 (by decide),normalize 4 5 (by decide)),(normalize 2 5 (by decide),normalize 3 5 (by decide))] := rfl
theorem completeAntipodalNeutrality (p : NewSector) :
 ((pairs p).map fun (a,b)=>add a b).all (fun q=>q==one)=true := by cases p <;> rfl
theorem pentaPairCoverage : ∀ i : Fin 4,
 ((pairs .penta).flatMap fun (a,b)=>[a,b]).any (fun q=>q==fraction (i.val+1) .penta)=true := by decide
theorem pentaCounts : (sectorPhenotype (.integer 5)).map (fun x=>(x.sector,x.colours,x.mediators,x.confinementPairCount))=.ok (5,5,24,2) := rfl
theorem pentaRatios : (sectorPhenotype (.integer 5)).map (fun x=>((x.shortfall.num,x.shortfall.den),(x.coupling.num,x.coupling.den),(x.betaSlope.num,x.betaSlope.den)))=.ok ((1,5),(4,5),(4,1)) := rfl
theorem everyCompleteFibreNeutral (p : NewSector) : (phenotype p).map Phenotype.neutralCompleteFibre=.ok one := by cases p <;> rfl
theorem everyTubeCloses (p : NewSector) : (phenotype p).map Phenotype.tubeClosesTo=.ok one := by cases p <;> rfl
theorem everyCarrierRecord (p : NewSector) : (phenotype p).map (fun x=>(x.carrierMassRecord,x.carrierSpeed,x.fluxTubeWidth))=.ok ("empty-One",one,half) := by cases p <;> rfl
theorem pentaMediatorsFromGeneratedLadder : PrimeSectorLadder.mediatorCount (.integer 5)=(phenotype .penta).map Phenotype.mediators := by
 unfold PrimeSectorLadder.mediatorCount
 rw [PrimeSectorLadder.completeLadder]
 rfl
theorem pentaCouplingFromGeneratedLadder : PrimeSectorLadder.sectorCoupling (.integer 5)=(phenotype .penta).map Phenotype.coupling := by
 unfold PrimeSectorLadder.sectorCoupling
 rw [PrimeSectorLadder.completeLadder]
 rfl
theorem pentaChargeKindsFromInventory : SectorInventory.chargeKindCount (.integer 5)=(phenotype .penta).map Phenotype.colours := by
 unfold SectorInventory.chargeKindCount
 rw [PrimeSectorLadder.completeLadder]
 rfl
theorem retainedCausalCarrier (n : Nat) :
 (StrongCarrierMasslessConfined.masslessCausalTrace (.integer (.ofNat (n+2)))).map (fun c=>(c.massLabel,c.restCaptureRecord,c.causalSpeed))=.ok ([],[],one) :=
 StrongCarrierMasslessConfinedGeneral.originalEveryCausalEmptyMass n
theorem retainedCausalSuccessor (k : Nat) :
 wholeRatio (k+2)=add (wholeRatio (k+1)) one :=
 StrongCarrierMasslessConfinedGeneral.originalCausalSuccessor k
theorem retainedTubeBoundary (n : Nat) :
 (StrongCarrierMasslessConfined.confiningTubeTrace (.integer (.ofNat (n+2)))).map (fun t=>(t.tubeWidth,t.fieldCarrier,t.isolatedColourCarrierRecord,t.completedInfinityUsed))=
 .ok (half,normalize 2 3 (by decide),[],false) :=
 StrongCarrierMasslessConfinedGeneral.originalEveryTubeBoundary n
end SFT.Physics.NewSectorPhenotype
