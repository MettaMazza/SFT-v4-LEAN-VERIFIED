import SFT.Materials.ProcCastingHistoryEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcCastingHistoryExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcCastingHistoryEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","PROC-001 uniquely retains charge-filled-retained-mould-region-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcCastingHistoryEntryWitnesses.witnesses.map ProcCastingHistoryEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcCastingHistoryEntryGrammar.candidates.map ProcCastingHistoryEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcCastingHistoryEntryEvidence.registration sourceHash),("census",ProcCastingHistoryEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcCastingHistoryEntryEvidence.closure ds),("controls",ProcCastingHistoryEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcCastingHistoryExecution
