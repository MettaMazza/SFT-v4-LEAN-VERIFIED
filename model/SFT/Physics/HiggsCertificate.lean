import SFT.Physics.HiggsTerminal
namespace SFT.Physics.HiggsCertificate
open LeptonIntervals HiggsGround HiggsTerminal
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 vacuumCensus : List Row
 displacedGround : Rat
 leadingMassRatio : Rat
 leadingSelfCoupling : Rat
 scalarDirectionSupport : Nat
 activeScalarDirections : Nat
 generationCoverDepth : Nat
 terminalReturn : Rat
 terminalMassRatio : Rat
 terminalSelfCoupling : Rat
 routeCrossLock : Routes
 absenceGroundRejected : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11⟩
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
    rfl

def theoremCertificate : Except String Certificate := do
 let (vacuum,mass,coupling) ← leadingHiggsRungs
 let rows ← vacuumGroundCensus
 let first ← match rows with | []=>.error "IndexError" | h::_=>.ok h
 .ok ⟨rows,vacuum,← LeptonRatios.divide mass vacuum,coupling,← HiggsTerminal.scalarDirectionSupport,← HiggsTerminal.activeScalarDirections,← HiggsTerminal.generationCoverDepth,← terminalHiggsReturn,← terminalHiggsMassRatio,← terminalHiggsSelfCoupling,← HiggsTerminal.routeCrossLock,!first.displacedGround⟩
theorem originalReturnedCounts : (theoremCertificate.map (fun c=>(c.vacuumCensus.length,c.scalarDirectionSupport,c.activeScalarDirections,c.generationCoverDepth,c.absenceGroundRejected)))=.ok (3,6,5,5,true) := rfl
#print axioms theoremCertificate
#print axioms originalReturnedCounts
end SFT.Physics.HiggsCertificate
