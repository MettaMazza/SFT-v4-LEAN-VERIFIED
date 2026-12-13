import SFT.Materials.MicroDislocationReactionEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroDislocationReactionExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroDislocationReactionEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","MICRO-003 uniquely retains held-orientation-line-reaction-climb-cross-slip-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroDislocationReactionEntryWitnesses.witnesses.map MicroDislocationReactionEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroDislocationReactionEntryGrammar.candidates.map MicroDislocationReactionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroDislocationReactionEntryEvidence.registration sourceHash),("census",MicroDislocationReactionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroDislocationReactionEntryEvidence.closure ds),("controls",MicroDislocationReactionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroDislocationReactionExecution
