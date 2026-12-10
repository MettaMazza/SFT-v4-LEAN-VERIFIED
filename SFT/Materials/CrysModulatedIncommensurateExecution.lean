import SFT.Materials.CrysModulatedIncommensurateEntryEvidence
import SFT.Materials.CrysExperiment
import SFT.Materials.CrysIndependent
namespace SFT.Materials.CrysModulatedIncommensurateExecution
open SFT.Host.Canonical
def specification : CrysExperiment.Spec :=
 let registration := CrysModulatedIncommensurateEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","CRYS-007 uniquely retains independent-modulation-successor-and-compound-index-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CrysModulatedIncommensurateEntryWitnesses.witnesses.map CrysModulatedIncommensurateEntryWitnesses.Witness.passed⟩
def empirical := CrysExperiment.validate specification
def independent := CrysIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CrysModulatedIncommensurateEntryGrammar.candidates.map CrysModulatedIncommensurateEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CrysModulatedIncommensurateEntryEvidence.registration sourceHash),("census",CrysModulatedIncommensurateEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CrysModulatedIncommensurateEntryEvidence.closure ds),("controls",CrysModulatedIncommensurateEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CrysModulatedIncommensurateExecution
