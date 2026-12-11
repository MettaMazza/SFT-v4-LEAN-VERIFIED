import SFT.Materials.ProcAdditiveBuildEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcAdditiveBuildExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcAdditiveBuildEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","PROC-004 uniquely retains layer-meltpool-powderbatch-build-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcAdditiveBuildEntryWitnesses.witnesses.map ProcAdditiveBuildEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcAdditiveBuildEntryGrammar.candidates.map ProcAdditiveBuildEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcAdditiveBuildEntryEvidence.registration sourceHash),("census",ProcAdditiveBuildEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcAdditiveBuildEntryEvidence.closure ds),("controls",ProcAdditiveBuildEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcAdditiveBuildExecution
