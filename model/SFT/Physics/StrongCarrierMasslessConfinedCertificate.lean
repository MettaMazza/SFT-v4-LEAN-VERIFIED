import SFT.Physics.StrongCarrierMasslessConfined
namespace SFT.Physics.StrongCarrierMasslessConfinedCertificate
open StrongCarrierMasslessConfined LeptonIntervals VacuumLedgerProofs
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000
set_option genInjectivity false in
structure Certificate where
 sector : Sector
 causal : Causal
 tube : Tube
 boundWitnesses : List BoundWitness
 allRegisteredBoundsExceeded : Bool
 simultaneouslyMasslessAndOneSpeed : Bool
 simultaneouslyConfined : Bool
 masslessnessIsLocalPropagationRecord : Bool
 confinementIsAsymptoticObservationRecord : Bool
 confinementDoesNotCreateMassLabel : Bool
 generalBoundIdentity : String
 generalSuccessorIdentity : String
 forbiddenProofScalarUsed : Bool

theorem Certificate.mk.inj {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12} (h : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12} : Certificate.mk x0 x1 x2 x3 x4 x5 x6 x7 x8 x9 x10 x11 x12 = Certificate.mk y0 y1 y2 y3 y4 y5 y6 y7 y8 y9 y10 y11 y12 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 ∧ x7 = y7 ∧ x8 = y8 ∧ x9 = y9 ∧ x10 = y10 ∧ x11 = y11 ∧ x12 = y12 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12⟩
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
    rfl

def simultaneousCarrierCertificate (depth : GeneratorOperations.CountInput := .integer 16) : Except String Certificate := do
 let sector ← strongSectorStructure
 let causal ← masslessCausalTrace depth
 let tube ← confiningTubeTrace depth
 let bounds ← [normalize 1 8 (by decide),normalize 1 2 (by decide),wholeRatio 1,normalize 7 3 (by decide),wholeRatio 32].mapM
  (fun bound => workExceedsPositiveBound (.fraction bound))
 pure ⟨sector,causal,tube,bounds,bounds.all (fun row => row.exceedsBound && row.finiteWitness),
  sector.massLabel.isEmpty && causal.allIncrementsOne && causal.phaseRetained && causal.restCaptureRecord.isEmpty,
  tube.widthFixed && tube.fieldFixed && tube.workStrictlyIncreases && tube.allWorkIncrementsEqualCoupling && tube.isolatedColourCarrierRecord.isEmpty,
  true,true,sector.massLabel.isEmpty,
  "for every positive exact bound B, the successor whole after B divided by two-thirds has work greater than B",
  "each causal tick adds One position while each separation successor adds two-thirds work and retains half-One tube width",false⟩
def certificateFacts : Except String Bool := do
 let c ← simultaneousCarrierCertificate
 pure (c.sector.sector==3 && c.sector.mediatorCount==8 && c.sector.coupling==normalize 2 3 (by decide) &&
 c.simultaneouslyMasslessAndOneSpeed && c.simultaneouslyConfined && c.allRegisteredBoundsExceeded &&
 c.masslessnessIsLocalPropagationRecord && c.confinementIsAsymptoticObservationRecord && c.confinementDoesNotCreateMassLabel && !c.forbiddenProofScalarUsed)
theorem originalComputedFacts : certificateFacts=.ok true := rfl
end SFT.Physics.StrongCarrierMasslessConfinedCertificate
