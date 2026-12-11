import SFT.Materials.MicroPrecipitateInclusionEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroPrecipitateInclusionExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroPrecipitateInclusionEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","MICRO-006 uniquely retains matrix-inclusion-recurrence-and-common-return-boundary with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroPrecipitateInclusionEntryWitnesses.witnesses.map MicroPrecipitateInclusionEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroPrecipitateInclusionEntryGrammar.candidates.map MicroPrecipitateInclusionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroPrecipitateInclusionEntryEvidence.registration sourceHash),("census",MicroPrecipitateInclusionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroPrecipitateInclusionEntryEvidence.closure ds),("controls",MicroPrecipitateInclusionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroPrecipitateInclusionExecution
