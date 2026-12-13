import SFT.Materials.ProcFormingEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcFormingExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcFormingEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","PROC-002 uniquely retains element-before-after-load-temperature-texture with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcFormingEntryWitnesses.witnesses.map ProcFormingEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcFormingEntryGrammar.candidates.map ProcFormingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcFormingEntryEvidence.registration sourceHash),("census",ProcFormingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcFormingEntryEvidence.closure ds),("controls",ProcFormingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcFormingExecution
