import SFT.Materials.ClassRefractoryEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassRefractoryExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassRefractoryEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","CLASS-004 uniquely retains service-survival-retained-phase-refractory-history with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassRefractoryEntryWitnesses.witnesses.map ClassRefractoryEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassRefractoryEntryGrammar.candidates.map ClassRefractoryEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassRefractoryEntryEvidence.registration sourceHash),("census",ClassRefractoryEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassRefractoryEntryEvidence.closure ds),("controls",ClassRefractoryEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassRefractoryExecution
