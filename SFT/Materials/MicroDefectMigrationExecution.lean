import SFT.Materials.MicroDefectMigrationEntryEvidence
import SFT.Materials.MicroExperiment
import SFT.Materials.MicroIndependent
namespace SFT.Materials.MicroDefectMigrationExecution
open SFT.Host.Canonical
def specification : MicroExperiment.Spec :=
 let registration := MicroDefectMigrationEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","MICRO-002 uniquely retains adjacent-site-axis-oriented-complete-migration-word with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MicroDefectMigrationEntryWitnesses.witnesses.map MicroDefectMigrationEntryWitnesses.Witness.passed⟩
def empirical := MicroExperiment.validate specification
def independent := MicroIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MicroDefectMigrationEntryGrammar.candidates.map MicroDefectMigrationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MicroDefectMigrationEntryEvidence.registration sourceHash),("census",MicroDefectMigrationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MicroDefectMigrationEntryEvidence.closure ds),("controls",MicroDefectMigrationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MicroDefectMigrationExecution
