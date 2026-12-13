import SFT.Materials.NanoSurfaceVolumeEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoSurfaceVolumeExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoSurfaceVolumeEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","NANO-005 uniquely retains counted-boundary-interior-successor-surface-part with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoSurfaceVolumeEntryWitnesses.witnesses.map NanoSurfaceVolumeEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoSurfaceVolumeEntryGrammar.candidates.map NanoSurfaceVolumeEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoSurfaceVolumeEntryEvidence.registration sourceHash),("census",NanoSurfaceVolumeEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoSurfaceVolumeEntryEvidence.closure ds),("controls",NanoSurfaceVolumeEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoSurfaceVolumeExecution
