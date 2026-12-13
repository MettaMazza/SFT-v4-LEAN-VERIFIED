import SFT.Materials.NanoLayerStackEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoLayerStackExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoLayerStackEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","NANO-003 uniquely retains ordered-layer-interface-registry-word with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoLayerStackEntryWitnesses.witnesses.map NanoLayerStackEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoLayerStackEntryGrammar.candidates.map NanoLayerStackEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoLayerStackEntryEvidence.registration sourceHash),("census",NanoLayerStackEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoLayerStackEntryEvidence.closure ds),("controls",NanoLayerStackEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoLayerStackExecution
