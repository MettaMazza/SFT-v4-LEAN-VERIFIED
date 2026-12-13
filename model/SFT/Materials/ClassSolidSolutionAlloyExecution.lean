import SFT.Materials.ClassSolidSolutionAlloyEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassSolidSolutionAlloyExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassSolidSolutionAlloyEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","CLASS-001 uniquely retains constituent-phase-label-exact-alloy-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassSolidSolutionAlloyEntryWitnesses.witnesses.map ClassSolidSolutionAlloyEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassSolidSolutionAlloyEntryGrammar.candidates.map ClassSolidSolutionAlloyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassSolidSolutionAlloyEntryEvidence.registration sourceHash),("census",ClassSolidSolutionAlloyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassSolidSolutionAlloyEntryEvidence.closure ds),("controls",ClassSolidSolutionAlloyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassSolidSolutionAlloyExecution
