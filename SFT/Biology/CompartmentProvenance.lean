import SFT.Host.Text
namespace SFT.Biology.CompartmentProvenance
structure Obligation where
 claimId : String
 title : String
 subbranch : String
 carrier : String
 relation : String
 organization : String
 observation : String
 statement : String
def original : Obligation := ⟨"SFT-BIO-COMPARTMENT-PROVENANCE-001","Compartment lineage provenance","compartment_identity","source-bound-compartment-carrier","predecessor-to-successor-boundary-map","division-fusion-and-transfer-recorded","lineage-window-declared","Compartment identity claims require an unbroken predecessor-to-successor record across division, fusion, growth and component turnover."⟩
def carrierWitness : Bool := !(SFT.Host.Text.equal original.carrier "")
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.organization)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.observation original.relation)
theorem carrierWitnessPassed : carrierWitness = true := by rfl
theorem relationWitnessPassed : relationWitness = true := by rfl
theorem boundaryWitnessPassed : boundaryWitness = true := by rfl
end SFT.Biology.CompartmentProvenance
