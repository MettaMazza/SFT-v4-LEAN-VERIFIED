import SFT.Materials.ProcPowderProcessingEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcPowderProcessingExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcPowderProcessingEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","PROC-009 uniquely retains particle-compacted-uncompacted-pressure-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcPowderProcessingEntryWitnesses.witnesses.map ProcPowderProcessingEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcPowderProcessingEntryGrammar.candidates.map ProcPowderProcessingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcPowderProcessingEntryEvidence.registration sourceHash),("census",ProcPowderProcessingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcPowderProcessingEntryEvidence.closure ds),("controls",ProcPowderProcessingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcPowderProcessingExecution
