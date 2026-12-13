import SFT.Materials.MechCreepRuptureEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechCreepRuptureExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechCreepRuptureEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","MECH-010 uniquely retains time-ordered-creep-path-and-rupture-custody with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechCreepRuptureEntryWitnesses.witnesses.map MechCreepRuptureEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechCreepRuptureEntryGrammar.candidates.map MechCreepRuptureEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechCreepRuptureEntryEvidence.registration sourceHash),("census",MechCreepRuptureEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechCreepRuptureEntryEvidence.closure ds),("controls",MechCreepRuptureEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechCreepRuptureExecution
