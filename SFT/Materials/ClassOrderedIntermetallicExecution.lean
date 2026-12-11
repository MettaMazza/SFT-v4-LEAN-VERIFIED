import SFT.Materials.ClassOrderedIntermetallicEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassOrderedIntermetallicExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassOrderedIntermetallicEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","CLASS-002 uniquely retains ordered-site-occupancy-compound-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassOrderedIntermetallicEntryWitnesses.witnesses.map ClassOrderedIntermetallicEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassOrderedIntermetallicEntryGrammar.candidates.map ClassOrderedIntermetallicEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassOrderedIntermetallicEntryEvidence.registration sourceHash),("census",ClassOrderedIntermetallicEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassOrderedIntermetallicEntryEvidence.closure ds),("controls",ClassOrderedIntermetallicEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassOrderedIntermetallicExecution
