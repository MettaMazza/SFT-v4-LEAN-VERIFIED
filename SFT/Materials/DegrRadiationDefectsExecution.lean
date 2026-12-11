import SFT.Materials.DegrRadiationDefectsEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrRadiationDefectsExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrRadiationDefectsEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","DEGR-007 uniquely retains created-retained-recovered-defect-exposure-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrRadiationDefectsEntryWitnesses.witnesses.map DegrRadiationDefectsEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrRadiationDefectsEntryGrammar.candidates.map DegrRadiationDefectsEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrRadiationDefectsEntryEvidence.registration sourceHash),("census",DegrRadiationDefectsEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrRadiationDefectsEntryEvidence.closure ds),("controls",DegrRadiationDefectsEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrRadiationDefectsExecution
