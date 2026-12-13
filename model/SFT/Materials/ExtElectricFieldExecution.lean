import SFT.Materials.ExtElectricFieldEntryEvidence
import SFT.Materials.ExtLedgerExperiment
import SFT.Materials.ExtIndependent
namespace SFT.Materials.ExtElectricFieldExecution
open SFT.Host.Canonical
def specification : ExtLedgerExperiment.Spec :=
 let registration := ExtElectricFieldEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","EXT-004 uniquely retains positive-electric-field-state-transition-path with complete carrier, condition path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ExtElectricFieldEntryWitnesses.witnesses.map ExtElectricFieldEntryWitnesses.Witness.passed⟩
def empirical := ExtLedgerExperiment.validate specification
def independent := ExtIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ExtElectricFieldEntryGrammar.candidates.map ExtElectricFieldEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ExtElectricFieldEntryEvidence.registration sourceHash),("census",ExtElectricFieldEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ExtElectricFieldEntryEvidence.closure ds),("controls",ExtElectricFieldEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ExtElectricFieldExecution
