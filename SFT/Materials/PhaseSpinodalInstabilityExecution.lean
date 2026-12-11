import SFT.Materials.PhaseSpinodalInstabilityEntryEvidence
import SFT.Materials.PhaseLedgerExperiment
import SFT.Materials.PhaseIndependent
namespace SFT.Materials.PhaseSpinodalInstabilityExecution
open SFT.Host.Canonical
def specification : PhaseLedgerExperiment.Spec :=
 let registration := PhaseSpinodalInstabilityEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","PHASE-005 uniquely retains three-site-separation-amplifying-or-restoring-instability-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  PhaseSpinodalInstabilityEntryWitnesses.witnesses.map PhaseSpinodalInstabilityEntryWitnesses.Witness.passed⟩
def empirical := PhaseLedgerExperiment.validate specification
def independent := PhaseIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := PhaseSpinodalInstabilityEntryGrammar.candidates.map PhaseSpinodalInstabilityEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",PhaseSpinodalInstabilityEntryEvidence.registration sourceHash),("census",PhaseSpinodalInstabilityEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",PhaseSpinodalInstabilityEntryEvidence.closure ds),("controls",PhaseSpinodalInstabilityEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.PhaseSpinodalInstabilityExecution
