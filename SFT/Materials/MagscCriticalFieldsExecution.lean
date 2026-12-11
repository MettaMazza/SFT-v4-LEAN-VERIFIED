import SFT.Materials.MagscCriticalFieldsEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscCriticalFieldsExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscCriticalFieldsEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","MAGSC-009 uniquely retains ordered-critical-fields-Meissner-mixed-normal with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscCriticalFieldsEntryWitnesses.witnesses.map MagscCriticalFieldsEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscCriticalFieldsEntryGrammar.candidates.map MagscCriticalFieldsEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscCriticalFieldsEntryEvidence.registration sourceHash),("census",MagscCriticalFieldsEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscCriticalFieldsEntryEvidence.closure ds),("controls",MagscCriticalFieldsEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscCriticalFieldsExecution
