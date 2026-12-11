import SFT.Materials.CrysPairDistributionEntryEvidence
import SFT.Materials.CrysExperiment
import SFT.Materials.CrysIndependent
namespace SFT.Materials.CrysPairDistributionExecution
open SFT.Host.Canonical
def specification : CrysExperiment.Spec :=
 let registration := CrysPairDistributionEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","CRYS-008 uniquely retains complete-positive-pair-separation-multiplicity-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CrysPairDistributionEntryWitnesses.witnesses.map CrysPairDistributionEntryWitnesses.Witness.passed⟩
def empirical := CrysExperiment.validate specification
def independent := CrysIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CrysPairDistributionEntryGrammar.candidates.map CrysPairDistributionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CrysPairDistributionEntryEvidence.registration sourceHash),("census",CrysPairDistributionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CrysPairDistributionEntryEvidence.closure ds),("controls",CrysPairDistributionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CrysPairDistributionExecution
