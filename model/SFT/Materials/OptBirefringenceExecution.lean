import SFT.Materials.OptBirefringenceEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptBirefringenceExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptBirefringenceEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","OPT-005 uniquely retains two-polarization-axis-ratio-positive-gap-anisotropy with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptBirefringenceEntryWitnesses.witnesses.map OptBirefringenceEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptBirefringenceEntryGrammar.candidates.map OptBirefringenceEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptBirefringenceEntryEvidence.registration sourceHash),("census",OptBirefringenceEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptBirefringenceEntryEvidence.closure ds),("controls",OptBirefringenceEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptBirefringenceExecution
