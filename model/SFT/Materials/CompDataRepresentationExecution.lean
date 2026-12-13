import SFT.Materials.CompDataRepresentationEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompDataRepresentationExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompDataRepresentationEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","COMP-001 uniquely retains identity-structure-property-provenance-record with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompDataRepresentationEntryWitnesses.witnesses.map CompDataRepresentationEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompDataRepresentationEntryGrammar.candidates.map CompDataRepresentationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompDataRepresentationEntryEvidence.registration sourceHash),("census",CompDataRepresentationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompDataRepresentationEntryEvidence.closure ds),("controls",CompDataRepresentationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompDataRepresentationExecution
