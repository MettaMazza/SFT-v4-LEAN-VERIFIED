import SFT.Materials.MechFractureEnergyEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechFractureEnergyExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechFractureEnergyEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","MECH-007 uniquely retains exact-work-per-new-surface-fracture-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechFractureEnergyEntryWitnesses.witnesses.map MechFractureEnergyEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechFractureEnergyEntryGrammar.candidates.map MechFractureEnergyEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechFractureEnergyEntryEvidence.registration sourceHash),("census",MechFractureEnergyEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechFractureEnergyEntryEvidence.closure ds),("controls",MechFractureEnergyEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechFractureEnergyExecution
