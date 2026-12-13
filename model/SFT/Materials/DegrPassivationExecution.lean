import SFT.Materials.DegrPassivationEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrPassivationExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrPassivationEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","DEGR-003 uniquely retains site-protected-broken-film-condition-boundary with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrPassivationEntryWitnesses.witnesses.map DegrPassivationEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrPassivationEntryGrammar.candidates.map DegrPassivationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrPassivationEntryEvidence.registration sourceHash),("census",DegrPassivationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrPassivationEntryEvidence.closure ds),("controls",DegrPassivationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrPassivationExecution
