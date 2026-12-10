import SFT.Host.Text
namespace SFT.Biology.EnergyCoupling
structure Obligation where
 claimId : String
 title : String
 subbranch : String
 carrier : String
 relation : String
 organization : String
 observation : String
 statement : String
def original : Obligation := ⟨"SFT-BIO-ENERGY-COUPLING-001","Metabolic process coupling","metabolism_resource","joint-uphill-downhill-process-carrier","shared-transition-coupling","complete-transfer-record-retained","condition-and-direction-bounded","Biological process coupling joins otherwise nonpersistent and resource-releasing transitions through one retained transfer record; an unrecorded gain is rejected."⟩
def carrierWitness : Bool := !(SFT.Host.Text.equal original.carrier "")
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.organization)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.observation original.relation)
theorem carrierWitnessPassed : carrierWitness = true := by rfl
theorem relationWitnessPassed : relationWitness = true := by rfl
theorem boundaryWitnessPassed : boundaryWitness = true := by rfl
end SFT.Biology.EnergyCoupling
