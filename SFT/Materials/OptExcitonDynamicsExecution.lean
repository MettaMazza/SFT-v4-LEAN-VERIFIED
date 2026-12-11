import SFT.Materials.OptExcitonDynamicsEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptExcitonDynamicsExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptExcitonDynamicsEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","OPT-010 uniquely retains generated-transported-recombined-retained-exciton-history with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptExcitonDynamicsEntryWitnesses.witnesses.map OptExcitonDynamicsEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptExcitonDynamicsEntryGrammar.candidates.map OptExcitonDynamicsEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptExcitonDynamicsEntryEvidence.registration sourceHash),("census",OptExcitonDynamicsEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptExcitonDynamicsEntryEvidence.closure ds),("controls",OptExcitonDynamicsEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptExcitonDynamicsExecution
