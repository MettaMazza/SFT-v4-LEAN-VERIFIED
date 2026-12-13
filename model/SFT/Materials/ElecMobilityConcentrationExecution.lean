import SFT.Materials.ElecMobilityConcentrationEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecMobilityConcentrationExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecMobilityConcentrationEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","ELEC-002 uniquely retains concentration-mobility-separated-carrier-flow with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecMobilityConcentrationEntryWitnesses.witnesses.map ElecMobilityConcentrationEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecMobilityConcentrationEntryGrammar.candidates.map ElecMobilityConcentrationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecMobilityConcentrationEntryEvidence.registration sourceHash),("census",ElecMobilityConcentrationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecMobilityConcentrationEntryEvidence.closure ds),("controls",ElecMobilityConcentrationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecMobilityConcentrationExecution
