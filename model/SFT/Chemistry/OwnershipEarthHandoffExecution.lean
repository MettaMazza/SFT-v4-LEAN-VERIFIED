import SFT.Chemistry.OwnershipEarthHandoffEntryEvidence
import SFT.Chemistry.HandoffExperiment
import SFT.Chemistry.HandoffIndependent
namespace SFT.Chemistry.OwnershipEarthHandoffExecution
open SFT.Host.Canonical
def specification : HandoffExperiment.Spec :=
 let registration := OwnershipEarthHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"004",OwnershipEarthHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  OwnershipEarthHandoffEntryWitnesses.witnesses.map OwnershipEarthHandoffEntryWitnesses.Witness.passed⟩
def empirical := HandoffExperiment.validate specification
def independent := HandoffIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := OwnershipEarthHandoffEntryGrammar.candidates.map OwnershipEarthHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OwnershipEarthHandoffEntryEvidence.registration sourceHash),("census",OwnershipEarthHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OwnershipEarthHandoffEntryEvidence.closure ds),("controls",OwnershipEarthHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Chemistry.OwnershipEarthHandoffExecution
