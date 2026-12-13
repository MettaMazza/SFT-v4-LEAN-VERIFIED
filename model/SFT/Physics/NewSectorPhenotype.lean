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
set_option genInjectivity false in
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

theorem Phenotype.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} (h : Phenotype.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Phenotype.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Phenotype.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13} : Phenotype.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 = Phenotype.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 := by
  constructor
  · exact Phenotype.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13⟩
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
    rfl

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
