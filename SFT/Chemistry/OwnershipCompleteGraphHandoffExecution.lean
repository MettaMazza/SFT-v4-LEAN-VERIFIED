import SFT.Chemistry.OwnershipCompleteGraphHandoffEntryEvidence
import SFT.Chemistry.HandoffExperiment
import SFT.Chemistry.HandoffIndependent
namespace SFT.Chemistry.OwnershipCompleteGraphHandoffExecution
open SFT.Host.Canonical
def specification : HandoffExperiment.Spec :=
 let registration := OwnershipCompleteGraphHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"006",OwnershipCompleteGraphHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  OwnershipCompleteGraphHandoffEntryWitnesses.witnesses.map OwnershipCompleteGraphHandoffEntryWitnesses.Witness.passed⟩
def empirical := HandoffExperiment.validate specification
def independent := HandoffIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := OwnershipCompleteGraphHandoffEntryGrammar.candidates.map OwnershipCompleteGraphHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OwnershipCompleteGraphHandoffEntryEvidence.registration sourceHash),("census",OwnershipCompleteGraphHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OwnershipCompleteGraphHandoffEntryEvidence.closure ds),("controls",OwnershipCompleteGraphHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Chemistry.OwnershipCompleteGraphHandoffExecution
