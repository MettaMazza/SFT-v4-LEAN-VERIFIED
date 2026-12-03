import SFT.Physics.NewSectorPhenotype
namespace SFT.Physics.NewSectorBeta
open NewSectorPhenotype LeptonIntervals GeneratorOperations
def sectorBetaSlope (sector : CountInput) : Except String Rat := do
 let row ← sectorPhenotype sector
 LeptonRatios.divide row.coupling row.shortfall
theorem pentaSlope : sectorBetaSlope (.integer 5)=.ok (normalize 4 1 (by decide)) := rfl
theorem heptaSlope : sectorBetaSlope (.integer 7)=.ok (normalize 6 1 (by decide)) := rfl
theorem everyAdmittedSlope (p : NewSector) :
 (sectorBetaSlope (.integer (.ofNat (number p)))).map (fun q=>(q.num,q.den))=.ok (.ofNat (number p-1),1) := by cases p <;> rfl
theorem reconstructsOne (p : NewSector) :
 (phenotype p).map (fun row=>add row.coupling row.shortfall)=.ok one := by cases p <;> rfl
theorem reusesPhenotypeRatio (p : NewSector) :
 sectorBetaSlope (.integer (.ofNat (number p)))=(phenotype p).map Phenotype.betaSlope := by cases p <;> rfl
theorem distinctSlopes : sectorBetaSlope (.integer 5)≠sectorBetaSlope (.integer 7) := by
 intro h
 have e : (4:Int)=(6:Int) := congrArg (fun result : Except String Rat=>match result with | .ok q=>q.num | .error _=>0) h
 have different : (4:Nat)≠6 := by decide
 exact different (congrArg Int.natAbs e)
theorem originalGuardRetained (input : CountInput) (message : String)
 (h : sectorPhenotype input=.error message) : sectorBetaSlope input=.error message := by
 unfold sectorBetaSlope
 rw [h];rfl
end SFT.Physics.NewSectorBeta
