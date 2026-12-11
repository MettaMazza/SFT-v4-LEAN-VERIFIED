import SFT.Materials.PhaseGlassArrestEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseGlassArrestExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseGlassArrestEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","PHASE-009 uniquely retains observation-to-relaxation-recurrence-arrest-boundary with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseGlassArrestEntryWitnesses.witnesses.map PhaseGlassArrestEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseGlassArrestEntryGrammar.candidates.map PhaseGlassArrestEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseGlassArrestEntryEvidence.registration sourceHash),("census",PhaseGlassArrestEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseGlassArrestEntryEvidence.closure ds),("controls",PhaseGlassArrestEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseGlassArrestExecution
