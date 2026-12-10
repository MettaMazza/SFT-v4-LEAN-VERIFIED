import SFT.Host.Text
namespace SFT.Biology.NestedCompartment
structure Obligation where
 claimId : String
 title : String
 subbranch : String
 carrier : String
 relation : String
 organization : String
 observation : String
 statement : String
def original : Obligation := ⟨"SFT-BIO-NESTED-COMPARTMENT-001","Nested biological compartments","compartment_identity","finite-compartment-tree-carrier","parent-child-containment","each-boundary-and-transfer-retained","nesting-depth-declared","Nested biological organization is a finite containment tree in which every compartment boundary, side label and cross-boundary transfer remains separately reconstructible."⟩
def carrierWitness : Bool := !(SFT.Host.Text.equal original.carrier "")
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.organization)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.observation original.relation)
theorem carrierWitnessPassed : carrierWitness = true := by rfl
theorem relationWitnessPassed : relationWitness = true := by rfl
theorem boundaryWitnessPassed : boundaryWitness = true := by rfl
end SFT.Biology.NestedCompartment
