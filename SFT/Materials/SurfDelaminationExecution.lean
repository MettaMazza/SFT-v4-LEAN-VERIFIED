import SFT.Materials.SurfDelaminationEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfDelaminationExecution
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfDelaminationEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","SURF-008 uniquely retains layer-substrate-intact-separated-front-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfDelaminationEntryWitnesses.witnesses.map SurfDelaminationEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfDelaminationEntryGrammar.candidates.map SurfDelaminationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfDelaminationEntryEvidence.registration sourceHash),("census",SurfDelaminationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfDelaminationEntryEvidence.closure ds),("controls",SurfDelaminationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfDelaminationExecution
