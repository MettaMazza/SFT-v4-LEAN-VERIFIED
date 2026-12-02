import SFT.EngineeringTranslation.StructuralModel
namespace SFT.EngineeringTranslation.EngineeringLightweightDeployment
structure Obligation where
 claim_id : String
 title : String
 family : String
 carrier : String
 relation : String
 retained_record : String
 evidence_boundary : String
 statement : String
 falsification_condition : String
def original : Obligation := ⟨"SFT-ENG-LIGHTWEIGHT-DEPLOYMENT-001","Lightweight deployment","cross_platform_accessibility","artifact-minimal-runtime-install-carrier","declared-package-to-working-system-relation","runtime-dependencies-size-permissions-network-and-failures-held","installation-environment-bounded","Lightweight deployment declares and minimizes runtime dependencies, permissions, downloads and infrastructure.","Reject if Docker, a cloud service, administrator access or a hidden heavyweight dependency is silently required."⟩
def carrierWitness : Bool := !original.carrier.isEmpty
def relationWitness : Bool := !(SFT.Host.Text.equal original.relation original.retained_record)
def boundaryWitness : Bool := !(SFT.Host.Text.equal original.evidence_boundary original.carrier)
def exactFoldWitness : Bool :=
 (match StructuralModel.structuralWitnesses.find? (fun row => SFT.Host.Text.equal row.1 "cross_platform_count_positive_finite") with
 | none => false
 | some row => row.2)
theorem carrierWitnessPassed : carrierWitness = true := rfl
theorem relationWitnessPassed : relationWitness = true := rfl
theorem boundaryWitnessPassed : boundaryWitness = true := rfl
theorem exactFoldWitnessPassed : exactFoldWitness = true := by rfl
end SFT.EngineeringTranslation.EngineeringLightweightDeployment
