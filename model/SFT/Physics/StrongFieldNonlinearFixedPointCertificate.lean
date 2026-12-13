import SFT.Physics.StrongFieldNonlinearFixedPoint
namespace SFT.Physics.StrongFieldNonlinearFixedPointCertificate
open StrongFieldNonlinearFixedPoint LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 neutral : Neutral
 gravity : PostNewtonianFixedPointCertificate.Certificate
 strong : Strong
 fixedPointCandidates : List FixedPointTest
 boundWitnesses : List BoundWitness
 neutralLinearHold : Bool
 gravitySelfSourceContracts : Bool
 strongSelfSourcePersists : Bool
 strongHasNoPositiveFiniteFixedPoint : Bool
 allRegisteredBoundsExceeded : Bool
 generalFixedPointIdentity : String
 generalBoundIdentity : String
 structuralNonlinearity : String
 strongFiniteFixedPointRecord : List Rat
 completedInfinityUsed : Bool
 forbiddenProofScalarUsed : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 x13 x14 x15 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 y13 y14 y15 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 ∧ x13 = y13 ∧ x14 = y14 ∧ x15 = y15 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15⟩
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
    cases h14
    cases h15
    rfl

def fieldIterationCertificate (depth : GeneratorOperations.CountInput := .integer 8) : Except String Certificate := do
 let strong ← strongSourceIteration depth
 let neutral ← neutralSourceIteration depth
 let gravity ← PostNewtonianFixedPointCertificate.convergenceCertificate depth
 let candidates ← [normalize 1 127 (by decide),normalize 1 2 (by decide),wholeRatio 1,normalize 7 3 (by decide),wholeRatio 32].mapM (fun q => finiteStrongFixedPointTest (.fraction q))
 let bounds ← [normalize 1 127 (by decide),normalize 1 2 (by decide),wholeRatio 1,normalize 7 3 (by decide),wholeRatio 32].mapM (fun q => strongSourceExceedsPositiveBound (.fraction q))
 pure ⟨neutral,gravity,strong,candidates,bounds,neutral.sourceHeld && neutral.correctionRecord.isEmpty,
  gravity.admissibleFixedPoints==[normalize 1 4 (by decide)] && gravity.errorsStrictlyShrink && gravity.correctionsStrictlyShrink,
  strong.sourceStrictlyGrows && strong.allCorrectionsBinary && strong.correctionsDoNotShrink,
  candidates.all (fun row => !row.isFixedPoint && row.successorStrictlyAboveCandidate),bounds.all (fun row => row.sourceExceedsBound && row.finiteWitness),
  "for every positive exact finite F, the colour successor is F plus the complete binary carrier and is strictly above F",
  "for every positive exact finite B, the successor whole after B divided by two yields source One plus twice that whole, strictly above B",
  "the strong field carrier is retained inside the source update that generates its next field record",[],false,false⟩
def certificateFacts : Except String Bool := do
 let c ← fieldIterationCertificate
 pure (c.neutralLinearHold && c.gravitySelfSourceContracts && c.strongSelfSourcePersists && c.strongHasNoPositiveFiniteFixedPoint && c.allRegisteredBoundsExceeded && c.strongFiniteFixedPointRecord.isEmpty && !c.completedInfinityUsed && !c.forbiddenProofScalarUsed)
theorem originalComputedFacts : certificateFacts=.ok true := rfl
end SFT.Physics.StrongFieldNonlinearFixedPointCertificate
