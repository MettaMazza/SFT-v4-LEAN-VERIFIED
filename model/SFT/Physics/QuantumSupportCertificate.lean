import SFT.Physics.QuantumSupportJoint
import SFT.Physics.QuantumSupportBell
namespace SFT.Physics.QuantumSupportCertificate
open QuantumSupportPreparation QuantumSupportWalsh QuantumSupportJoint QuantumSupportBell LeptonIntervals
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 walsh : Bool
 depth : Bool
 spacing : Bool
 depthTwoFloor : Bool
 joints : Bool
 coprime : Bool
 bell : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 = Certificate.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl

def theoremCertificate : Except String Certificate := do
 let walsh ← completeWalshCensus (.integer 4)
 let twoThree ← jointSubsetCensus (.integer 2) (.integer 3)
 let threeFive ← jointSubsetCensus (.integer 3) (.integer 5)
 let bell := bellLocalRecordCensus
 let inclusive := settingInclusiveNoSignalSupport
 let depthThree ← preparationDepth (.integer 8)
 let depthTwoWords ← binaryWords (.integer 2)
 let depthTwo ← walshSupportCertificate (.integer 2) (depthTwoWords.take 2)
 let depthThreeWords ← binaryWords (.integer 3)
 let spacings ← [normalize 1 8 (by decide),normalize 2 9 (by decide),normalize 3 7 (by decide),normalize 5 11 (by decide)].mapM fun spacing => do
  let c ← spacingCancellationCertificate (.integer 3) (depthThreeWords.take 1) spacing
  pure c.spacingCancelled
 let firstTrace ← coprimeTraceCensus (.integer 2) (.integer 3)
 let secondTrace ← coprimeTraceCensus (.integer 3) (.integer 5)
 pure ⟨walsh.allPass && walsh.candidateSupports==65808,
  depthThree.depth==3 && VelocityComposition.ratEqual depthThree.branchUnit (normalize 1 8 (by decide)),
  spacings.all id,
  VelocityComposition.ratEqual depthTwo.squaredProduct (normalize 1 16 (by decide)) && VelocityComposition.ratEqual (normalize 1 16 (by decide)) depthTwo.squaredFloor,
  [twoThree,threeFive].all (fun c => c.censusComplete && c.fullProductFactorable && c.projectionsComplete && c.remoteRelabelInvariant),
  firstTrace.oneVisit && secondTrace.oneVisit,
  bell.allBounded && bell.maximumWins==3 && inclusive.allRelations && inclusive.noSignalling⟩
end SFT.Physics.QuantumSupportCertificate
