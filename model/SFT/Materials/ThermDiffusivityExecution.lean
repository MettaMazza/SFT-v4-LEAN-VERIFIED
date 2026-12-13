import SFT.Materials.ThermDiffusivityEntryEvidence
import SFT.Materials.ThermLedgerExperiment
import SFT.Materials.ThermIndependent
namespace SFT.Materials.ThermDiffusivityExecution
open SFT.Host.Canonical
def specification : ThermLedgerExperiment.Spec :=
 let registration := ThermDiffusivityEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","THERM-001 uniquely retains conductivity-over-density-specific-heat-exact-diffusivity-part with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ThermDiffusivityEntryWitnesses.witnesses.map ThermDiffusivityEntryWitnesses.Witness.passed⟩
def empirical := ThermLedgerExperiment.validate specification
def independent := ThermIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ThermDiffusivityEntryGrammar.candidates.map ThermDiffusivityEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ThermDiffusivityEntryEvidence.registration sourceHash),("census",ThermDiffusivityEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ThermDiffusivityEntryEvidence.closure ds),("controls",ThermDiffusivityEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ThermDiffusivityExecution
