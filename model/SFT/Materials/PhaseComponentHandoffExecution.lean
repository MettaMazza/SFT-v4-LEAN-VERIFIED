import SFT.Materials.PhaseComponentHandoffEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseComponentHandoffExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseComponentHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","PHASE-003 uniquely retains component-wise-equal-handoff-across-distinct-phase-words with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseComponentHandoffEntryWitnesses.witnesses.map PhaseComponentHandoffEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseComponentHandoffEntryGrammar.candidates.map PhaseComponentHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseComponentHandoffEntryEvidence.registration sourceHash),("census",PhaseComponentHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseComponentHandoffEntryEvidence.closure ds),("controls",PhaseComponentHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseComponentHandoffExecution
