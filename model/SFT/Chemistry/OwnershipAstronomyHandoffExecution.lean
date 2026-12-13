import SFT.Chemistry.OwnershipAstronomyHandoffEntryEvidence
import SFT.Chemistry.HandoffExperiment
import SFT.Chemistry.HandoffIndependent
namespace SFT.Chemistry.OwnershipAstronomyHandoffExecution
open SFT.Host.Canonical
def specification : HandoffExperiment.Spec :=
 let registration := OwnershipAstronomyHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"005",OwnershipAstronomyHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  OwnershipAstronomyHandoffEntryWitnesses.witnesses.map OwnershipAstronomyHandoffEntryWitnesses.Witness.passed⟩
def empirical := HandoffExperiment.validate specification
def independent := HandoffIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := OwnershipAstronomyHandoffEntryGrammar.candidates.map OwnershipAstronomyHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OwnershipAstronomyHandoffEntryEvidence.registration sourceHash),("census",OwnershipAstronomyHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OwnershipAstronomyHandoffEntryEvidence.closure ds),("controls",OwnershipAstronomyHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Chemistry.OwnershipAstronomyHandoffExecution
