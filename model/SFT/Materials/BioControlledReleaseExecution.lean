import SFT.Materials.BioControlledReleaseEntryEvidence
import SFT.Materials.BioLedgerExperiment
import SFT.Materials.BioIndependent
namespace SFT.Materials.BioControlledReleaseExecution
open SFT.Host.Canonical
def specification : BioLedgerExperiment.Spec :=
 let registration := BioControlledReleaseEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","BIO-006 uniquely retains loaded-released-retained-carrier-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  BioControlledReleaseEntryWitnesses.witnesses.map BioControlledReleaseEntryWitnesses.Witness.passed⟩
def empirical := BioLedgerExperiment.validate specification
def independent := BioIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := BioControlledReleaseEntryGrammar.candidates.map BioControlledReleaseEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",BioControlledReleaseEntryEvidence.registration sourceHash),("census",BioControlledReleaseEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",BioControlledReleaseEntryEvidence.closure ds),("controls",BioControlledReleaseEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.BioControlledReleaseExecution
