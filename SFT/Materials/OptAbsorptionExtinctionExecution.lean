import SFT.Materials.OptAbsorptionExtinctionEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptAbsorptionExtinctionExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptAbsorptionExtinctionEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","OPT-001 uniquely retains incident-transmitted-reflected-absorbed-scattered-extinction-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptAbsorptionExtinctionEntryWitnesses.witnesses.map OptAbsorptionExtinctionEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptAbsorptionExtinctionEntryGrammar.candidates.map OptAbsorptionExtinctionEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptAbsorptionExtinctionEntryEvidence.registration sourceHash),("census",OptAbsorptionExtinctionEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptAbsorptionExtinctionEntryEvidence.closure ds),("controls",OptAbsorptionExtinctionEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptAbsorptionExtinctionExecution
