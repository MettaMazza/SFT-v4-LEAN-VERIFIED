import SFT.Materials.MechViscoplasticFlowEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechViscoplasticFlowExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechViscoplasticFlowEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","MECH-004 uniquely retains applied-recovered-permanent-deformation-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechViscoplasticFlowEntryWitnesses.witnesses.map MechViscoplasticFlowEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechViscoplasticFlowEntryGrammar.candidates.map MechViscoplasticFlowEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechViscoplasticFlowEntryEvidence.registration sourceHash),("census",MechViscoplasticFlowEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechViscoplasticFlowEntryEvidence.closure ds),("controls",MechViscoplasticFlowEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechViscoplasticFlowExecution
