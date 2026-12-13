import SFT.Materials.ThermBoundaryResistanceEntryEvidence
import SFT.Materials.ThermLedgerExperiment
import SFT.Materials.ThermIndependent
namespace SFT.Materials.ThermBoundaryResistanceExecution
open SFT.Host.Canonical
def specification : ThermLedgerExperiment.Spec :=
 let registration := ThermBoundaryResistanceEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","THERM-002 uniquely retains interface-held-temperature-drop-area-per-heat-flow-reciprocal-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ThermBoundaryResistanceEntryWitnesses.witnesses.map ThermBoundaryResistanceEntryWitnesses.Witness.passed⟩
def empirical := ThermLedgerExperiment.validate specification
def independent := ThermIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ThermBoundaryResistanceEntryGrammar.candidates.map ThermBoundaryResistanceEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ThermBoundaryResistanceEntryEvidence.registration sourceHash),("census",ThermBoundaryResistanceEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ThermBoundaryResistanceEntryEvidence.closure ds),("controls",ThermBoundaryResistanceEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ThermBoundaryResistanceExecution
