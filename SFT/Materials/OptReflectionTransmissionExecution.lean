import SFT.Materials.OptReflectionTransmissionEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptReflectionTransmissionExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptReflectionTransmissionEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","OPT-002 uniquely retains incident-reflection-transmission-retained-geometry-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptReflectionTransmissionEntryWitnesses.witnesses.map OptReflectionTransmissionEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptReflectionTransmissionEntryGrammar.candidates.map OptReflectionTransmissionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptReflectionTransmissionEntryEvidence.registration sourceHash),("census",OptReflectionTransmissionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptReflectionTransmissionEntryEvidence.closure ds),("controls",OptReflectionTransmissionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptReflectionTransmissionExecution
