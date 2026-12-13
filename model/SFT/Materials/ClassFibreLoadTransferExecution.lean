import SFT.Materials.ClassFibreLoadTransferEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassFibreLoadTransferExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassFibreLoadTransferEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","CLASS-006 uniquely retains fibre-matrix-interface-load-orientation-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassFibreLoadTransferEntryWitnesses.witnesses.map ClassFibreLoadTransferEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassFibreLoadTransferEntryGrammar.candidates.map ClassFibreLoadTransferEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassFibreLoadTransferEntryEvidence.registration sourceHash),("census",ClassFibreLoadTransferEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassFibreLoadTransferEntryEvidence.closure ds),("controls",ClassFibreLoadTransferEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassFibreLoadTransferExecution
