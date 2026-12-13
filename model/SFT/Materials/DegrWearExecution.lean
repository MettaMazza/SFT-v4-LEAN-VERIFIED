import SFT.Materials.DegrWearEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrWearExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrWearEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","DEGR-006 uniquely retains abrasive-adhesive-erosive-retained-mode-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrWearEntryWitnesses.witnesses.map DegrWearEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrWearEntryGrammar.candidates.map DegrWearEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrWearEntryEvidence.registration sourceHash),("census",DegrWearEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrWearEntryEvidence.closure ds),("controls",DegrWearEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrWearExecution
