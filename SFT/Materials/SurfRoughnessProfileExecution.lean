import SFT.Materials.SurfRoughnessProfileEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfRoughnessProfileExecution
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfRoughnessProfileEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","SURF-005 uniquely retains height-word-lateral-scale-method-range with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfRoughnessProfileEntryWitnesses.witnesses.map SurfRoughnessProfileEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfRoughnessProfileEntryGrammar.candidates.map SurfRoughnessProfileEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfRoughnessProfileEntryEvidence.registration sourceHash),("census",SurfRoughnessProfileEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfRoughnessProfileEntryEvidence.closure ds),("controls",SurfRoughnessProfileEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfRoughnessProfileExecution
