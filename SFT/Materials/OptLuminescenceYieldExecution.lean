import SFT.Materials.OptLuminescenceYieldEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptLuminescenceYieldExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptLuminescenceYieldEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","OPT-003 uniquely retains absorbed-emitted-nonradiative-quantum-yield-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptLuminescenceYieldEntryWitnesses.witnesses.map OptLuminescenceYieldEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptLuminescenceYieldEntryGrammar.candidates.map OptLuminescenceYieldEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptLuminescenceYieldEntryEvidence.registration sourceHash),("census",OptLuminescenceYieldEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptLuminescenceYieldEntryEvidence.closure ds),("controls",OptLuminescenceYieldEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptLuminescenceYieldExecution
