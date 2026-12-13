import SFT.Materials.ThermPhononMeanPathEntryEvidence
import SFT.Materials.ThermLedgerExperiment
import SFT.Materials.ThermIndependent
namespace SFT.Materials.ThermPhononMeanPathExecution
open SFT.Host.Canonical
def specification : ThermLedgerExperiment.Spec :=
 let registration := ThermPhononMeanPathEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","THERM-003 uniquely retains complete-phonon-path-segment-scattering-event-mean-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ThermPhononMeanPathEntryWitnesses.witnesses.map ThermPhononMeanPathEntryWitnesses.Witness.passed⟩
def empirical := ThermLedgerExperiment.validate specification
def independent := ThermIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ThermPhononMeanPathEntryGrammar.candidates.map ThermPhononMeanPathEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ThermPhononMeanPathEntryEvidence.registration sourceHash),("census",ThermPhononMeanPathEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ThermPhononMeanPathEntryEvidence.closure ds),("controls",ThermPhononMeanPathEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ThermPhononMeanPathExecution
