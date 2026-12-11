import SFT.Materials.SurfAdhesionEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfAdhesionExecution
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfAdhesionEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","SURF-003 uniquely retains interface-link-separation-work-path-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfAdhesionEntryWitnesses.witnesses.map SurfAdhesionEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfAdhesionEntryGrammar.candidates.map SurfAdhesionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfAdhesionEntryEvidence.registration sourceHash),("census",SurfAdhesionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfAdhesionEntryEvidence.closure ds),("controls",SurfAdhesionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfAdhesionExecution
