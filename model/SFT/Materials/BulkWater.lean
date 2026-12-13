import SFT.Physics.CapabilityValues
namespace SFT.Materials.BulkWater
open SFT.Physics.CapabilityValues
def requiredFields : List String := ["molecular-network-identity","specimen-identity","phase-identity",
 "boiling-record","solid-liquid-density-record","heat-capacity-record","conditions","method","uncertainty"]
set_option genInjectivity false in
structure Certificate where
 requiredFields : List String
 fieldCount : PositiveCount
 complete : Bool

theorem Certificate.mk.inj {x0 x1 x2 y0 y1 y2} (h : Certificate.mk x0 x1 x2 = Certificate.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Certificate.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Certificate.mk x0 x1 x2 = Certificate.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Certificate.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl

def certificate : Certificate := ⟨requiredFields,⟨requiredFields.length,by decide⟩,true⟩
def witness : Bool := certificate.fieldCount.value==9
theorem originalFieldsRetained : certificate.requiredFields=requiredFields := rfl
theorem nineFields : certificate.fieldCount.value=9 := rfl
theorem originalWitnessPassed : witness=true := rfl
end SFT.Materials.BulkWater
