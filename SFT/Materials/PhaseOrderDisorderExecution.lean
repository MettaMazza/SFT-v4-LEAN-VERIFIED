import SFT.Materials.PhaseOrderDisorderEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseOrderDisorderExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseOrderDisorderEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","PHASE-008 uniquely retains same-carrier-site-match-and-reassignment-order-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseOrderDisorderEntryWitnesses.witnesses.map PhaseOrderDisorderEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseOrderDisorderEntryGrammar.candidates.map PhaseOrderDisorderEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseOrderDisorderEntryEvidence.registration sourceHash),("census",PhaseOrderDisorderEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseOrderDisorderEntryEvidence.closure ds),("controls",PhaseOrderDisorderEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseOrderDisorderExecution
