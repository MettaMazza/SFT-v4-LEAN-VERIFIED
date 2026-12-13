import SFT.Materials.ThermShockFatigueEntryEvidence
import SFT.Materials.ThermLedgerExperiment
import SFT.Materials.ThermIndependent
namespace SFT.Materials.ThermShockFatigueExecution
open SFT.Host.Canonical
def specification : ThermLedgerExperiment.Spec :=
 let registration := ThermShockFatigueEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","THERM-007 uniquely retains oriented-temperature-step-cycle-crack-critical-boundary-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ThermShockFatigueEntryWitnesses.witnesses.map ThermShockFatigueEntryWitnesses.Witness.passed⟩
def empirical := ThermLedgerExperiment.validate specification
def independent := ThermIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ThermShockFatigueEntryGrammar.candidates.map ThermShockFatigueEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ThermShockFatigueEntryEvidence.registration sourceHash),("census",ThermShockFatigueEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ThermShockFatigueEntryEvidence.closure ds),("controls",ThermShockFatigueEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ThermShockFatigueExecution
