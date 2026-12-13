import SFT.Materials.SoftJammingEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftJammingExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftJammingEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","SOFT-008 uniquely retains before-after-applied-resisted-jamming-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftJammingEntryWitnesses.witnesses.map SoftJammingEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftJammingEntryGrammar.candidates.map SoftJammingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftJammingEntryEvidence.registration sourceHash),("census",SoftJammingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftJammingEntryEvidence.closure ds),("controls",SoftJammingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftJammingExecution
