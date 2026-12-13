import SFT.Materials.MicroCoarseningTransferEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroCoarseningTransferExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroCoarseningTransferEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","MICRO-007 uniquely retains conserved-particle-carrier-transfer-and-absence with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroCoarseningTransferEntryWitnesses.witnesses.map MicroCoarseningTransferEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroCoarseningTransferEntryGrammar.candidates.map MicroCoarseningTransferEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroCoarseningTransferEntryEvidence.registration sourceHash),("census",MicroCoarseningTransferEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroCoarseningTransferEntryEvidence.closure ds),("controls",MicroCoarseningTransferEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroCoarseningTransferExecution
