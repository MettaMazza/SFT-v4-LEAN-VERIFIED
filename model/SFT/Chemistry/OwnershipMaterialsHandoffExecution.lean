import SFT.Chemistry.OwnershipMaterialsHandoffEntryEvidence
import SFT.Chemistry.HandoffExperiment
import SFT.Chemistry.HandoffIndependent
namespace SFT.Chemistry.OwnershipMaterialsHandoffExecution
open SFT.Host.Canonical
def specification : HandoffExperiment.Spec :=
 let registration := OwnershipMaterialsHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"001",OwnershipMaterialsHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  OwnershipMaterialsHandoffEntryWitnesses.witnesses.map OwnershipMaterialsHandoffEntryWitnesses.Witness.passed⟩
def empirical := HandoffExperiment.validate specification
def independent := HandoffIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := OwnershipMaterialsHandoffEntryGrammar.candidates.map OwnershipMaterialsHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OwnershipMaterialsHandoffEntryEvidence.registration sourceHash),("census",OwnershipMaterialsHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OwnershipMaterialsHandoffEntryEvidence.closure ds),("controls",OwnershipMaterialsHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Chemistry.OwnershipMaterialsHandoffExecution
