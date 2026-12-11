import SFT.Materials.NanoPhaseBoundaryEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoPhaseBoundaryExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoPhaseBoundaryEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","NANO-006 uniquely retains size-phase-method-conditioned-transition-boundary with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoPhaseBoundaryEntryWitnesses.witnesses.map NanoPhaseBoundaryEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoPhaseBoundaryEntryGrammar.candidates.map NanoPhaseBoundaryEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoPhaseBoundaryEntryEvidence.registration sourceHash),("census",NanoPhaseBoundaryEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoPhaseBoundaryEntryEvidence.closure ds),("controls",NanoPhaseBoundaryEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoPhaseBoundaryExecution
