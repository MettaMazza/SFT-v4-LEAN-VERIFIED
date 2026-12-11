import SFT.Materials.PhaseMetastableRetentionEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseMetastableRetentionExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseMetastableRetentionEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","PHASE-004 uniquely retains nonterminal-state-retention-until-exact-escape-transition with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseMetastableRetentionEntryWitnesses.witnesses.map PhaseMetastableRetentionEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseMetastableRetentionEntryGrammar.candidates.map PhaseMetastableRetentionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseMetastableRetentionEntryEvidence.registration sourceHash),("census",PhaseMetastableRetentionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseMetastableRetentionEntryEvidence.closure ds),("controls",PhaseMetastableRetentionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseMetastableRetentionExecution
