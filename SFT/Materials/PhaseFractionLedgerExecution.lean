import SFT.Materials.PhaseFractionLedgerEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseFractionLedgerExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseFractionLedgerEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","PHASE-001 uniquely retains complete-held-phase-partition-and-one-recomposition with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseFractionLedgerEntryWitnesses.witnesses.map PhaseFractionLedgerEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseFractionLedgerEntryGrammar.candidates.map PhaseFractionLedgerEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseFractionLedgerEntryEvidence.registration sourceHash),("census",PhaseFractionLedgerEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseFractionLedgerEntryEvidence.closure ds),("controls",PhaseFractionLedgerEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseFractionLedgerExecution
