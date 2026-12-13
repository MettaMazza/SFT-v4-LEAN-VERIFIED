import SFT.Materials.SoftGelNetworkEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftGelNetworkExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftGelNetworkEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","SOFT-002 uniquely retains node-link-spanning-response-gel-network with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftGelNetworkEntryWitnesses.witnesses.map SoftGelNetworkEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftGelNetworkEntryGrammar.candidates.map SoftGelNetworkEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftGelNetworkEntryEvidence.registration sourceHash),("census",SoftGelNetworkEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftGelNetworkEntryEvidence.closure ds),("controls",SoftGelNetworkEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftGelNetworkExecution
