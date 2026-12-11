import SFT.Materials.SustDurabilityExtensionEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustDurabilityExtensionExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustDurabilityExtensionEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","SUST-006 uniquely retains identity-baseline-extension-intervention-evidence with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustDurabilityExtensionEntryWitnesses.witnesses.map SustDurabilityExtensionEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustDurabilityExtensionEntryGrammar.candidates.map SustDurabilityExtensionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustDurabilityExtensionEntryEvidence.registration sourceHash),("census",SustDurabilityExtensionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustDurabilityExtensionEntryEvidence.closure ds),("controls",SustDurabilityExtensionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustDurabilityExtensionExecution
