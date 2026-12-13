import SFT.Materials.ExtRadiationEntryEvidence
import SFT.Materials.ExtLedgerExperiment
import SFT.Materials.ExtIndependent
namespace SFT.Materials.ExtRadiationExecution
open SFT.Host.Canonical
def specification : ExtLedgerExperiment.Spec :=
 let registration := ExtRadiationEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","EXT-007 uniquely retains radiation-event-defect-state-transition-path with complete carrier, condition path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ExtRadiationEntryWitnesses.witnesses.map ExtRadiationEntryWitnesses.Witness.passed⟩
def empirical := ExtLedgerExperiment.validate specification
def independent := ExtIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ExtRadiationEntryGrammar.candidates.map ExtRadiationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ExtRadiationEntryEvidence.registration sourceHash),("census",ExtRadiationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ExtRadiationEntryEvidence.closure ds),("controls",ExtRadiationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ExtRadiationExecution
