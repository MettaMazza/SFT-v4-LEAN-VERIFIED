import SFT.Materials.MicroGrainGrowthEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroGrainGrowthExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroGrainGrowthEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","MICRO-004 uniquely retains boundary-cell-per-grain-cell-curvature-transfer with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroGrainGrowthEntryWitnesses.witnesses.map MicroGrainGrowthEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroGrainGrowthEntryGrammar.candidates.map MicroGrainGrowthEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroGrainGrowthEntryEvidence.registration sourceHash),("census",MicroGrainGrowthEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroGrainGrowthEntryEvidence.closure ds),("controls",MicroGrainGrowthEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroGrainGrowthExecution
