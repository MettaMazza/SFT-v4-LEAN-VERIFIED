import SFT.Physics.InflationGrowth
import SFT.Physics.VelocityComposition
namespace SFT.Physics.InflationGrowthCertificate
open InflationGrowth LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 volume : Nat
 depth : Nat
 support : Nat
 scalar : Rat
 tensor : Rat
 completePrimordialPartition : Bool
 exactDuration : Nat
 growthTrace : List Rat
 strictGrowth : Bool
 transfer : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9⟩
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
    rfl


def certificate : Except String Certificate := do
 let (depth,support) ← generatorCover
 let scalar ← scalarSupportShare
 let tensor ← tensorSupportShare
 let duration ← exactDoublingDepth (.integer (.ofNat support))
 let trace := perturbationGrowthTrace
 let first ← LeptonRatios.atIndex trace 0
 let second ← LeptonRatios.atIndex trace 1
 let third ← LeptonRatios.atIndex trace 2
 let checks ← [normalize 1 2 (by decide),wholeRatio 1,normalize 3 2 (by decide),wholeRatio 2,wholeRatio 3].mapM fun g => do
  let t ← forwardComponentTransfer g
  pure (VelocityComposition.ratEqual t.matterOverRadiation g)
 pure ⟨3^3,depth,support,scalar,tensor,
  VelocityComposition.ratEqual (add scalar tensor) (wholeRatio 1),duration,trace,
  first.blt second && second.blt third,checks.all id⟩

theorem originalCertificateCounts : certificate.toOption.map (fun c => (c.volume,c.depth,c.support,c.exactDuration))=some (27,5,32,5) := by decide +kernel

theorem originalCertificateFlags : certificate.toOption.map (fun c => c.completePrimordialPartition && c.strictGrowth && c.transfer)=some true := by decide +kernel
end SFT.Physics.InflationGrowthCertificate
