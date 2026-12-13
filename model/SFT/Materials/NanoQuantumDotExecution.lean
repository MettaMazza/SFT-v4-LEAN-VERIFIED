import SFT.Materials.NanoQuantumDotEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoQuantumDotExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoQuantumDotEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","NANO-004 uniquely retains finite-site-boundary-carrier-level-confinement with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoQuantumDotEntryWitnesses.witnesses.map NanoQuantumDotEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoQuantumDotEntryGrammar.candidates.map NanoQuantumDotEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoQuantumDotEntryEvidence.registration sourceHash),("census",NanoQuantumDotEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoQuantumDotEntryEvidence.closure ds),("controls",NanoQuantumDotEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoQuantumDotExecution
