import SFT.Materials.DegrWeatheringEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrWeatheringExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrWeatheringEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","DEGR-009 uniquely retains exposure-retained-changed-factor-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrWeatheringEntryWitnesses.witnesses.map DegrWeatheringEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrWeatheringEntryGrammar.candidates.map DegrWeatheringEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrWeatheringEntryEvidence.registration sourceHash),("census",DegrWeatheringEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrWeatheringEntryEvidence.closure ds),("controls",DegrWeatheringEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrWeatheringExecution
