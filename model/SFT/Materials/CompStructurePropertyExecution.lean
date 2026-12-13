import SFT.Materials.CompStructurePropertyEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompStructurePropertyExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompStructurePropertyEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","COMP-002 uniquely retains structure-property-scope-method-boundary with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompStructurePropertyEntryWitnesses.witnesses.map CompStructurePropertyEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompStructurePropertyEntryGrammar.candidates.map CompStructurePropertyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompStructurePropertyEntryEvidence.registration sourceHash),("census",CompStructurePropertyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompStructurePropertyEntryEvidence.closure ds),("controls",CompStructurePropertyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompStructurePropertyExecution
