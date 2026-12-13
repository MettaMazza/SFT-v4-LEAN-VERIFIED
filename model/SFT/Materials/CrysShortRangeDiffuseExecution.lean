import SFT.Materials.CrysShortRangeDiffuseEntryEvidence
import SFT.Materials.CrysExperiment
import SFT.Materials.CrysIndependent
namespace SFT.Materials.CrysShortRangeDiffuseExecution
open SFT.Host.Canonical
def specification : CrysExperiment.Spec :=
 let registration := CrysShortRangeDiffuseEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","CRYS-004 uniquely retains lag-labelled-local-pair-and-diffuse-support-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CrysShortRangeDiffuseEntryWitnesses.witnesses.map CrysShortRangeDiffuseEntryWitnesses.Witness.passed⟩
def empirical := CrysExperiment.validate specification
def independent := CrysIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CrysShortRangeDiffuseEntryGrammar.candidates.map CrysShortRangeDiffuseEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CrysShortRangeDiffuseEntryEvidence.registration sourceHash),("census",CrysShortRangeDiffuseEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CrysShortRangeDiffuseEntryEvidence.closure ds),("controls",CrysShortRangeDiffuseEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CrysShortRangeDiffuseExecution
