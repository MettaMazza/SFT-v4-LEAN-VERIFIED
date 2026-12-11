import SFT.Materials.ThermPhaseStorageEntryEvidence
import SFT.Materials.ThermLedgerExperiment
import SFT.Materials.ThermIndependent
namespace SFT.Materials.ThermPhaseStorageExecution
open SFT.Host.Canonical
def specification : ThermLedgerExperiment.Spec :=
 let registration := ThermPhaseStorageEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","THERM-006 uniquely retains sensible-latent-sensible-complete-phase-storage-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ThermPhaseStorageEntryWitnesses.witnesses.map ThermPhaseStorageEntryWitnesses.Witness.passed⟩
def empirical := ThermLedgerExperiment.validate specification
def independent := ThermIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ThermPhaseStorageEntryGrammar.candidates.map ThermPhaseStorageEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ThermPhaseStorageEntryEvidence.registration sourceHash),("census",ThermPhaseStorageEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ThermPhaseStorageEntryEvidence.closure ds),("controls",ThermPhaseStorageEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ThermPhaseStorageExecution
