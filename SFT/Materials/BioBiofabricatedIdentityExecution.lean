import SFT.Materials.BioBiofabricatedIdentityEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioBiofabricatedIdentityExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioBiofabricatedIdentityEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","BIO-008 uniquely retains biological-source-cell-process-input-output-custody with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioBiofabricatedIdentityEntryWitnesses.witnesses.map BioBiofabricatedIdentityEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioBiofabricatedIdentityEntryGrammar.candidates.map BioBiofabricatedIdentityEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioBiofabricatedIdentityEntryEvidence.registration sourceHash),("census",BioBiofabricatedIdentityEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioBiofabricatedIdentityEntryEvidence.closure ds),("controls",BioBiofabricatedIdentityEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioBiofabricatedIdentityExecution
