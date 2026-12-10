import SFT.Host.Text
namespace SFT.Biology.MetabolicTransformation
structure Obligation where
 claimId : String
 title : String
 subbranch : String
 carrier : String
 relation : String
 organization : String
 observation : String
 statement : String
def original : Obligation := ⟨"SFT-BIO-METABOLIC-TRANSFORMATION-001","Metabolic transformation conservation","metabolism_resource","complete-reactant-product-carrier","balanced-transformation-relation","atom-and-held-label-ledger-retained","reaction-boundary-declared","A metabolic transformation is admissible only when the complete constituent ledger balances and catalysts, resources and products remain separately identified."⟩
def carrierWitness : Bool := !(SFT.Host.Text.equal original.carrier "")
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.organization)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.observation original.relation)
theorem carrierWitnessPassed : carrierWitness = true := by rfl
theorem relationWitnessPassed : relationWitness = true := by rfl
theorem boundaryWitnessPassed : boundaryWitness = true := by rfl
end SFT.Biology.MetabolicTransformation
