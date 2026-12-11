import SFT.Materials.SurfFreeStateEnergyEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfFreeStateEnergyExecution
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfFreeStateEnergyEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","SURF-001 uniquely retains bulk-surface-state-condition-excess-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfFreeStateEnergyEntryWitnesses.witnesses.map SurfFreeStateEnergyEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfFreeStateEnergyEntryGrammar.candidates.map SurfFreeStateEnergyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfFreeStateEnergyEntryEvidence.registration sourceHash),("census",SurfFreeStateEnergyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfFreeStateEnergyEntryEvidence.closure ds),("controls",SurfFreeStateEnergyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfFreeStateEnergyExecution
