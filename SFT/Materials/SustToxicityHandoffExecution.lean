import SFT.Materials.SustToxicityHandoffEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustToxicityHandoffExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustToxicityHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","SUST-007 uniquely retains material-exposure-observation-scope-health-owner-handoff with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustToxicityHandoffEntryWitnesses.witnesses.map SustToxicityHandoffEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustToxicityHandoffEntryGrammar.candidates.map SustToxicityHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustToxicityHandoffEntryEvidence.registration sourceHash),("census",SustToxicityHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustToxicityHandoffEntryEvidence.closure ds),("controls",SustToxicityHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustToxicityHandoffExecution
