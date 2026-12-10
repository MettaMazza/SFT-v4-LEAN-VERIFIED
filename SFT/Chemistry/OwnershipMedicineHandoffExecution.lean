import SFT.Chemistry.OwnershipMedicineHandoffEntryEvidence
import SFT.Chemistry.HandoffExperiment
import SFT.Chemistry.HandoffIndependent
namespace SFT.Chemistry.OwnershipMedicineHandoffExecution
open SFT.Host.Canonical
def specification : HandoffExperiment.Spec :=
 let registration := OwnershipMedicineHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"003",OwnershipMedicineHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  OwnershipMedicineHandoffEntryWitnesses.witnesses.map OwnershipMedicineHandoffEntryWitnesses.Witness.passed⟩
def empirical := HandoffExperiment.validate specification
def independent := HandoffIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := OwnershipMedicineHandoffEntryGrammar.candidates.map OwnershipMedicineHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OwnershipMedicineHandoffEntryEvidence.registration sourceHash),("census",OwnershipMedicineHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OwnershipMedicineHandoffEntryEvidence.closure ds),("controls",OwnershipMedicineHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Chemistry.OwnershipMedicineHandoffExecution
