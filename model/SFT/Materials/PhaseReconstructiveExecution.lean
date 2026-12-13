import SFT.Materials.PhaseReconstructiveEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseReconstructiveExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseReconstructiveEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","PHASE-007 uniquely retains carrier-conserving-bond-breaking-and-forming-topology-change with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseReconstructiveEntryWitnesses.witnesses.map PhaseReconstructiveEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseReconstructiveEntryGrammar.candidates.map PhaseReconstructiveEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseReconstructiveEntryEvidence.registration sourceHash),("census",PhaseReconstructiveEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseReconstructiveEntryEvidence.closure ds),("controls",PhaseReconstructiveEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseReconstructiveExecution
