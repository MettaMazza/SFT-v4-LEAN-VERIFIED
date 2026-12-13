import SFT.Materials.OptLightScatteringEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptLightScatteringExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptLightScatteringEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","OPT-004 uniquely retains elastic-inelastic-unscattered-channel-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptLightScatteringEntryWitnesses.witnesses.map OptLightScatteringEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptLightScatteringEntryGrammar.candidates.map OptLightScatteringEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptLightScatteringEntryEvidence.registration sourceHash),("census",OptLightScatteringEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptLightScatteringEntryEvidence.closure ds),("controls",OptLightScatteringEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptLightScatteringExecution
