import SFT.Host.Text
namespace SFT.Biology.WasteExport
structure Obligation where
 claimId : String
 title : String
 subbranch : String
 carrier : String
 relation : String
 organization : String
 observation : String
 statement : String
def original : Obligation := ⟨"SFT-BIO-WASTE-EXPORT-001","Metabolic by-product and waste export","metabolism_resource","byproduct-and-boundary-carrier","internal-to-external-transfer","mass-identity-and-impact-retained","system-boundary-declared","Waste export is a recorded transfer of nonretained metabolic products across the compartment boundary; no product may disappear from the constituent ledger."⟩
def carrierWitness : Bool := !(SFT.Host.Text.equal original.carrier "")
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.organization)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.observation original.relation)
theorem carrierWitnessPassed : carrierWitness = true := by rfl
theorem relationWitnessPassed : relationWitness = true := by rfl
theorem boundaryWitnessPassed : boundaryWitness = true := by rfl
end SFT.Biology.WasteExport
