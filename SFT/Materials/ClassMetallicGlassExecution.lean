import SFT.Materials.ClassMetallicGlassEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassMetallicGlassExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassMetallicGlassEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","CLASS-008 uniquely retains local-order-nonperiodic-metastable-metallic-glass with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassMetallicGlassEntryWitnesses.witnesses.map ClassMetallicGlassEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassMetallicGlassEntryGrammar.candidates.map ClassMetallicGlassEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassMetallicGlassEntryEvidence.registration sourceHash),("census",ClassMetallicGlassEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassMetallicGlassEntryEvidence.closure ds),("controls",ClassMetallicGlassEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassMetallicGlassExecution
