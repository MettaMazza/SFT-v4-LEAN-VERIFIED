import SFT.Materials.SurfReactionEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfReactionExecution
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfReactionEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","SURF-006 uniquely retains surface-site-reactant-product-path-catalyst-handoff with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfReactionEntryWitnesses.witnesses.map SurfReactionEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfReactionEntryGrammar.candidates.map SurfReactionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfReactionEntryEvidence.registration sourceHash),("census",SurfReactionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfReactionEntryEvidence.closure ds),("controls",SurfReactionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfReactionExecution
