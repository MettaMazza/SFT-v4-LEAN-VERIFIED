import SFT.Materials.PhaseMartensiticEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseMartensiticExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseMartensiticEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","PHASE-006 uniquely retains atom-bijective-held-direction-cooperative-displacive-map with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseMartensiticEntryWitnesses.witnesses.map PhaseMartensiticEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseMartensiticEntryGrammar.candidates.map PhaseMartensiticEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseMartensiticEntryEvidence.registration sourceHash),("census",PhaseMartensiticEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseMartensiticEntryEvidence.closure ds),("controls",PhaseMartensiticEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseMartensiticExecution
