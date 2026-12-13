import SFT.Materials.ClassComplexAlloyEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassComplexAlloyExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassComplexAlloyEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","CLASS-003 uniquely retains complete-component-phase-complex-alloy-boundary with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassComplexAlloyEntryWitnesses.witnesses.map ClassComplexAlloyEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassComplexAlloyEntryGrammar.candidates.map ClassComplexAlloyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassComplexAlloyEntryEvidence.registration sourceHash),("census",ClassComplexAlloyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassComplexAlloyEntryEvidence.closure ds),("controls",ClassComplexAlloyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassComplexAlloyExecution
