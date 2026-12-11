import SFT.Materials.ClassArchitectedCellularEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassArchitectedCellularExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassArchitectedCellularEntryEvidence.registrationData ""
 ⟨registration.claimId,"012","CLASS-012 uniquely retains node-link-cell-topology-response-architecture with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassArchitectedCellularEntryWitnesses.witnesses.map ClassArchitectedCellularEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassArchitectedCellularEntryGrammar.candidates.map ClassArchitectedCellularEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassArchitectedCellularEntryEvidence.registration sourceHash),("census",ClassArchitectedCellularEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassArchitectedCellularEntryEvidence.closure ds),("controls",ClassArchitectedCellularEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassArchitectedCellularExecution
