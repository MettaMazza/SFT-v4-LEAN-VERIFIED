import SFT.Materials.ClassParticleLoadTransferEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassParticleLoadTransferExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassParticleLoadTransferEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","CLASS-007 uniquely retains particle-matrix-interface-load-distribution-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassParticleLoadTransferEntryWitnesses.witnesses.map ClassParticleLoadTransferEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassParticleLoadTransferEntryGrammar.candidates.map ClassParticleLoadTransferEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassParticleLoadTransferEntryEvidence.registration sourceHash),("census",ClassParticleLoadTransferEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassParticleLoadTransferEntryEvidence.closure ds),("controls",ClassParticleLoadTransferEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassParticleLoadTransferExecution
