import SFT.Materials.BioMechanicalMatchingEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioMechanicalMatchingExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioMechanicalMatchingEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","BIO-005 uniquely retains applied-material-tissue-interface-load-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioMechanicalMatchingEntryWitnesses.witnesses.map BioMechanicalMatchingEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioMechanicalMatchingEntryGrammar.candidates.map BioMechanicalMatchingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioMechanicalMatchingEntryEvidence.registration sourceHash),("census",BioMechanicalMatchingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioMechanicalMatchingEntryEvidence.closure ds),("controls",BioMechanicalMatchingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioMechanicalMatchingExecution
