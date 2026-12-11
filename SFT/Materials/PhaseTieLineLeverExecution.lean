import SFT.Materials.PhaseTieLineLeverEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseTieLineLeverExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseTieLineLeverEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","PHASE-002 uniquely retains coexistence-endpoint-tie-line-and-opposite-span-partition with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseTieLineLeverEntryWitnesses.witnesses.map PhaseTieLineLeverEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseTieLineLeverEntryGrammar.candidates.map PhaseTieLineLeverEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseTieLineLeverEntryEvidence.registration sourceHash),("census",PhaseTieLineLeverEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseTieLineLeverEntryEvidence.closure ds),("controls",PhaseTieLineLeverEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseTieLineLeverExecution
