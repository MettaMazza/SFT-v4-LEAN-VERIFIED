import SFT.Materials.ElecFiniteBarrierTunnellingEntryEvidence
import SFT.Materials.ElecLedgerExperiment
import SFT.Materials.ElecIndependent
namespace SFT.Materials.ElecFiniteBarrierTunnellingExecution
open SFT.Host.Canonical
def specification : ElecLedgerExperiment.Spec :=
 let registration := ElecFiniteBarrierTunnellingEntryEvidence.registrationData ""
 ⟨registration.claimId,"007","ELEC-007 uniquely retains finite-barrier-incident-transmitted-reflected-partition with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ElecFiniteBarrierTunnellingEntryWitnesses.witnesses.map ElecFiniteBarrierTunnellingEntryWitnesses.Witness.passed⟩
def empirical := ElecLedgerExperiment.validate specification
def independent := ElecIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ElecFiniteBarrierTunnellingEntryGrammar.candidates.map ElecFiniteBarrierTunnellingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ElecFiniteBarrierTunnellingEntryEvidence.registration sourceHash),("census",ElecFiniteBarrierTunnellingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ElecFiniteBarrierTunnellingEntryEvidence.closure ds),("controls",ElecFiniteBarrierTunnellingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ElecFiniteBarrierTunnellingExecution
