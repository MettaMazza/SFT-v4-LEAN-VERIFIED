import SFT.Physics.LorentzTransfer
namespace SFT.Physics.LorentzTransferEntryWitnesses
open LorentzTransfer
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

def same (a b : Rat) : Bool := !a.blt b && !b.blt a
def original := lorentzTransfer (.fraction ⟨1,4,by decide,by decide⟩) (.fraction ⟨1,2,by decide,by decide⟩)
def retainedCheck : Bool := match original with
 | .error _ => false
 | .ok x => same x.retainedForce ⟨3,16,by decide,by decide⟩
def partitionCheck : Bool := match original with
 | .error _ => false
 | .ok x => same (LeptonIntervals.add x.retainedForce x.motionShare) ⟨1,4,by decide,by decide⟩
def witnesses : List Witness := [⟨"retained","The exact retained force is three-sixteenths.",retainedCheck⟩,⟨"partition","Retained and motion shares reconstruct the source.",partitionCheck⟩]
theorem retainedCheckPassed : retainedCheck=true := by unfold retainedCheck original;rw [originalSourceRecord];rfl
theorem partitionCheckPassed : partitionCheck=true := by unfold partitionCheck original;rw [originalSourceRecord];rfl
theorem allWitnessesPass : witnesses.all Witness.passed=true := by
 change (retainedCheck && partitionCheck && true)=true
 rw [retainedCheckPassed,partitionCheckPassed]
 rfl
end SFT.Physics.LorentzTransferEntryWitnesses
