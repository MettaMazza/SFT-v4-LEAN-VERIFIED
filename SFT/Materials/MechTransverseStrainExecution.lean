import SFT.Materials.MechTransverseStrainEntryEvidence
import SFT.Materials.MechLedgerExperiment
import SFT.Materials.MechIndependent
namespace SFT.Materials.MechTransverseStrainExecution
open SFT.Host.Canonical
def specification : MechLedgerExperiment.Spec :=
 let registration := MechTransverseStrainEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","MECH-002 uniquely retains transverse-longitudinal-positive-part-and-held-direction with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "history", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MechTransverseStrainEntryWitnesses.witnesses.map MechTransverseStrainEntryWitnesses.Witness.passed⟩
def empirical := MechLedgerExperiment.validate specification
def independent := MechIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MechTransverseStrainEntryGrammar.candidates.map MechTransverseStrainEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MechTransverseStrainEntryEvidence.registration sourceHash),("census",MechTransverseStrainEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MechTransverseStrainEntryEvidence.closure ds),("controls",MechTransverseStrainEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MechTransverseStrainExecution
