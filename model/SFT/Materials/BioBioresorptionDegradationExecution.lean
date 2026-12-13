import SFT.Materials.BioBioresorptionDegradationEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioBioresorptionDegradationExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioBioresorptionDegradationEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","BIO-002 uniquely retains initial-retained-resorbed-product-path-ledger with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioBioresorptionDegradationEntryWitnesses.witnesses.map BioBioresorptionDegradationEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioBioresorptionDegradationEntryGrammar.candidates.map BioBioresorptionDegradationEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioBioresorptionDegradationEntryEvidence.registration sourceHash),("census",BioBioresorptionDegradationEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioBioresorptionDegradationEntryEvidence.closure ds),("controls",BioBioresorptionDegradationEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioBioresorptionDegradationExecution
