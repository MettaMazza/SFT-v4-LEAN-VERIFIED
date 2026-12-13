import SFT.EngineeringTranslation.NoOmissionProtocolAssembly
namespace SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryWitnesses
open NoOmissionProtocolAssembly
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

def witnesses : List Witness := [⟨"prior-five","The already sealed five-protocol family remains an immutable dependency.",priorFiveCheck⟩,⟨"sixth","The omitted human-participant protocol is separately sealed.",sixthCheck⟩,⟨"count","Five inherited physical/chemical protocols plus one human-participant protocol complete six obligations.",countCheck⟩]
theorem allWitnessesPass : witnesses.all Witness.passed = true := rfl
end SFT.EngineeringTranslation.NoOmissionProtocolAssemblyEntryWitnesses
