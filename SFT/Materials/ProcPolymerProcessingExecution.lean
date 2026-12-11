import SFT.Materials.ProcPolymerProcessingEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcPolymerProcessingExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcPolymerProcessingEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","PROC-008 uniquely retains chain-before-after-process-thermal-orientation with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcPolymerProcessingEntryWitnesses.witnesses.map ProcPolymerProcessingEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcPolymerProcessingEntryGrammar.candidates.map ProcPolymerProcessingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcPolymerProcessingEntryEvidence.registration sourceHash),("census",ProcPolymerProcessingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcPolymerProcessingEntryEvidence.closure ds),("controls",ProcPolymerProcessingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcPolymerProcessingExecution
