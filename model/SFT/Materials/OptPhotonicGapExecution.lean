import SFT.Materials.OptPhotonicGapEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptPhotonicGapExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptPhotonicGapEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","OPT-008 uniquely retains ordered-gap-periodic-support-confined-defect-mode with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptPhotonicGapEntryWitnesses.witnesses.map OptPhotonicGapEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptPhotonicGapEntryGrammar.candidates.map OptPhotonicGapEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptPhotonicGapEntryEvidence.registration sourceHash),("census",OptPhotonicGapEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptPhotonicGapEntryEvidence.closure ds),("controls",OptPhotonicGapEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptPhotonicGapExecution
