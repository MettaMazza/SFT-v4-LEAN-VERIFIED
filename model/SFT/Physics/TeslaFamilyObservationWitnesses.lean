import SFT.Physics.TeslaResonantTransfer
namespace SFT.Physics.TeslaFamilyObservationWitnesses
set_option genInjectivity false in
structure Witness where
 name : String
 statement : String
 passed : Bool

theorem Witness.mk.inj {x0 x1 x2 y0 y1 y2} (h : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Witness.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Witness.mk x0 x1 x2 = Witness.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Witness.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def boundedCheck : Bool := TeslaBoundedCavity.roundTrip ⟨7,by decide⟩ == 14
def oddCheck : Bool :=
 match (SFT.Foundation.CommonRefinement.indices 5).mapM (fun n=>TeslaOddQuarter.oddQuarterCount (.integer (.ofNat (n+1)))) with
 | .error _=>false
 | .ok xs=>xs==[1,3,5,7,9]
def orientationCheck : Bool :=
 match TeslaCommonModes.orientationInventory (.integer 3) with
 | .error _=>false
 | .ok row=>row.longitudinal==1 && row.transverse==2 && row.complete==3
def ledgerCheck : Bool :=
 let q:=(TeslaResonantTransfer.ledger TeslaResonantTransfer.quarter TeslaResonantTransfer.half TeslaResonantTransfer.quarter).reconstructed
 q.numerator==1 && q.denominator==1
def witnesses : List Witness := [⟨"bounded","Seven cells retain the exact fourteen-act outward-return witness.",boundedCheck⟩,⟨"odd","The first five opposed-role quarter counts are the odd family.",oddCheck⟩,⟨"orientation","Rank three retains one longitudinal and two transverse roles.",orientationCheck⟩,⟨"ledger","A distinct positive transfer partition exactly reconstructs the One.",ledgerCheck⟩]
theorem boundedPassed : boundedCheck=true := rfl
theorem oddPassed : oddCheck=true := rfl
theorem orientationPassed : orientationCheck=true := rfl
theorem ledgerPassed : ledgerCheck=true := rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := rfl
end SFT.Physics.TeslaFamilyObservationWitnesses
