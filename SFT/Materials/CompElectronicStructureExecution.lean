import SFT.Materials.CompElectronicStructureEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompElectronicStructureExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompElectronicStructureEntryEvidence.registrationData ""
 ⟨registration.claimId,"011","COMP-011 uniquely retains site-orbital-occupation-method-electronic with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompElectronicStructureEntryWitnesses.witnesses.map CompElectronicStructureEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompElectronicStructureEntryGrammar.candidates.map CompElectronicStructureEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompElectronicStructureEntryEvidence.registration sourceHash),("census",CompElectronicStructureEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompElectronicStructureEntryEvidence.closure ds),("controls",CompElectronicStructureEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompElectronicStructureExecution
