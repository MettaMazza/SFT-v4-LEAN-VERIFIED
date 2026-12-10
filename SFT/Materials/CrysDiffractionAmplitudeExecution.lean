import SFT.Materials.CrysDiffractionAmplitudeEntryEvidence
import SFT.Materials.CrysExperiment
import SFT.Materials.CrysIndependent
namespace SFT.Materials.CrysDiffractionAmplitudeExecution
open SFT.Host.Canonical
def specification : CrysExperiment.Spec :=
 let registration := CrysDiffractionAmplitudeEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","CRYS-001 uniquely retains period-four-phase-cancellation-and-coherent-pair-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CrysDiffractionAmplitudeEntryWitnesses.witnesses.map CrysDiffractionAmplitudeEntryWitnesses.Witness.passed⟩
def empirical := CrysExperiment.validate specification
def independent := CrysIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CrysDiffractionAmplitudeEntryGrammar.candidates.map CrysDiffractionAmplitudeEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CrysDiffractionAmplitudeEntryEvidence.registration sourceHash),("census",CrysDiffractionAmplitudeEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CrysDiffractionAmplitudeEntryEvidence.closure ds),("controls",CrysDiffractionAmplitudeEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CrysDiffractionAmplitudeExecution
