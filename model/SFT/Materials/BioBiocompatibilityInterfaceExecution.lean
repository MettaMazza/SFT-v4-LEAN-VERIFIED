import SFT.Materials.BioBiocompatibilityInterfaceEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioBiocompatibilityInterfaceExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioBiocompatibilityInterfaceEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","BIO-001 uniquely retains exposure-compatible-adverse-material-interface-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioBiocompatibilityInterfaceEntryWitnesses.witnesses.map BioBiocompatibilityInterfaceEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioBiocompatibilityInterfaceEntryGrammar.candidates.map BioBiocompatibilityInterfaceEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioBiocompatibilityInterfaceEntryEvidence.registration sourceHash),("census",BioBiocompatibilityInterfaceEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioBiocompatibilityInterfaceEntryEvidence.closure ds),("controls",BioBiocompatibilityInterfaceEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioBiocompatibilityInterfaceExecution
