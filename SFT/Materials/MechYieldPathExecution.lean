import SFT.Materials.MechYieldPathEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechYieldPathExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechYieldPathEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","MECH-005 uniquely retains first-retained-state-on-complete-loading-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechYieldPathEntryWitnesses.witnesses.map MechYieldPathEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechYieldPathEntryGrammar.candidates.map MechYieldPathEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechYieldPathEntryEvidence.registration sourceHash),("census",MechYieldPathEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechYieldPathEntryEvidence.closure ds),("controls",MechYieldPathEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechYieldPathExecution
