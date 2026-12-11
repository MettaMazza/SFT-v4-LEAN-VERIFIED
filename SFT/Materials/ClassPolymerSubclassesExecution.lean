import SFT.Materials.ClassPolymerSubclassesEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassPolymerSubclassesExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassPolymerSubclassesEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","CLASS-010 uniquely retains thermoplastic-thermoset-elastomer-response-distinction with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassPolymerSubclassesEntryWitnesses.witnesses.map ClassPolymerSubclassesEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassPolymerSubclassesEntryGrammar.candidates.map ClassPolymerSubclassesEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassPolymerSubclassesEntryEvidence.registration sourceHash),("census",ClassPolymerSubclassesEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassPolymerSubclassesEntryEvidence.closure ds),("controls",ClassPolymerSubclassesEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassPolymerSubclassesExecution
