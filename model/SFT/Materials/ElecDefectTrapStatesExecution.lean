import SFT.Materials.ElecDefectTrapStatesEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecDefectTrapStatesExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecDefectTrapStatesEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","ELEC-010 uniquely retains defect-occupied-unoccupied-trap-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecDefectTrapStatesEntryWitnesses.witnesses.map ElecDefectTrapStatesEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecDefectTrapStatesEntryGrammar.candidates.map ElecDefectTrapStatesEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecDefectTrapStatesEntryEvidence.registration sourceHash),("census",ElecDefectTrapStatesEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecDefectTrapStatesEntryEvidence.closure ds),("controls",ElecDefectTrapStatesEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecDefectTrapStatesExecution
