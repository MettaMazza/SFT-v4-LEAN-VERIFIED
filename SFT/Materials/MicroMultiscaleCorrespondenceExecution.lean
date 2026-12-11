import SFT.Materials.MicroMultiscaleCorrespondenceEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroMultiscaleCorrespondenceExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroMultiscaleCorrespondenceEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","MICRO-009 uniquely retains complete-site-weighted-feature-to-bulk-composition with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroMultiscaleCorrespondenceEntryWitnesses.witnesses.map MicroMultiscaleCorrespondenceEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroMultiscaleCorrespondenceEntryGrammar.candidates.map MicroMultiscaleCorrespondenceEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroMultiscaleCorrespondenceEntryEvidence.registration sourceHash),("census",MicroMultiscaleCorrespondenceEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroMultiscaleCorrespondenceEntryEvidence.closure ds),("controls",MicroMultiscaleCorrespondenceEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroMultiscaleCorrespondenceExecution
