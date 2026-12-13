import SFT.Materials.CrysTwinDomainEntryEvidence
import SFT.Materials.CrysExperiment
import SFT.Materials.CrysIndependent
namespace SFT.Materials.CrysTwinDomainExecution
open SFT.Host.Canonical
def specification : CrysExperiment.Spec :=
 let registration := CrysTwinDomainEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","CRYS-006 uniquely retains nonidentity-involution-and-two-domain-ledger with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CrysTwinDomainEntryWitnesses.witnesses.map CrysTwinDomainEntryWitnesses.Witness.passed⟩
def empirical := CrysExperiment.validate specification
def independent := CrysIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CrysTwinDomainEntryGrammar.candidates.map CrysTwinDomainEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CrysTwinDomainEntryEvidence.registration sourceHash),("census",CrysTwinDomainEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CrysTwinDomainEntryEvidence.closure ds),("controls",CrysTwinDomainEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CrysTwinDomainExecution
