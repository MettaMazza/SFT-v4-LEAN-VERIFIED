import SFT.Materials.NanoMoireSupercellEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoMoireSupercellExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoMoireSupercellEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","NANO-008 uniquely retains two-layer-least-positive-joint-recurrence with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoMoireSupercellEntryWitnesses.witnesses.map NanoMoireSupercellEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoMoireSupercellEntryGrammar.candidates.map NanoMoireSupercellEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoMoireSupercellEntryEvidence.registration sourceHash),("census",NanoMoireSupercellEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoMoireSupercellEntryEvidence.closure ds),("controls",NanoMoireSupercellEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoMoireSupercellExecution
