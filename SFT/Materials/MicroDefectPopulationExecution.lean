import SFT.Materials.MicroDefectPopulationEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroDefectPopulationExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroDefectPopulationEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","MICRO-001 uniquely retains complete-site-partition-and-rational-fraction-balance with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroDefectPopulationEntryWitnesses.witnesses.map MicroDefectPopulationEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroDefectPopulationEntryGrammar.candidates.map MicroDefectPopulationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroDefectPopulationEntryEvidence.registration sourceHash),("census",MicroDefectPopulationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroDefectPopulationEntryEvidence.closure ds),("controls",MicroDefectPopulationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroDefectPopulationExecution
