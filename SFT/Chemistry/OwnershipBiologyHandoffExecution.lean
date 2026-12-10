import SFT.Chemistry.OwnershipBiologyHandoffEntryEvidence
import SFT.Chemistry.HandoffExperiment
import SFT.Chemistry.HandoffIndependent
namespace SFT.Chemistry.OwnershipBiologyHandoffExecution
open SFT.Host.Canonical
def specification : HandoffExperiment.Spec :=
 let registration := OwnershipBiologyHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"002",OwnershipBiologyHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  OwnershipBiologyHandoffEntryWitnesses.witnesses.map OwnershipBiologyHandoffEntryWitnesses.Witness.passed⟩
def empirical := HandoffExperiment.validate specification
def independent := HandoffIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := OwnershipBiologyHandoffEntryGrammar.candidates.map OwnershipBiologyHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OwnershipBiologyHandoffEntryEvidence.registration sourceHash),("census",OwnershipBiologyHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OwnershipBiologyHandoffEntryEvidence.closure ds),("controls",OwnershipBiologyHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Chemistry.OwnershipBiologyHandoffExecution
