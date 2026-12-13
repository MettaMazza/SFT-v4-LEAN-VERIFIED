import SFT.Materials.DegrHydrogenUptakeEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrHydrogenUptakeExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrHydrogenUptakeEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","DEGR-005 uniquely retains presented-absorbed-rejected-affected-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrHydrogenUptakeEntryWitnesses.witnesses.map DegrHydrogenUptakeEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrHydrogenUptakeEntryGrammar.candidates.map DegrHydrogenUptakeEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrHydrogenUptakeEntryEvidence.registration sourceHash),("census",DegrHydrogenUptakeEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrHydrogenUptakeEntryEvidence.closure ds),("controls",DegrHydrogenUptakeEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrHydrogenUptakeExecution
