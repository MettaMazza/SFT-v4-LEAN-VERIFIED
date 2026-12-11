import SFT.Materials.NanoWireConfinementEntryEvidence
import SFT.Materials.NanoLedgerExperiment
import SFT.Materials.NanoIndependent
namespace SFT.Materials.NanoWireConfinementExecution
open SFT.Host.Canonical
def specification : NanoLedgerExperiment.Spec :=
 let registration := NanoWireConfinementEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","NANO-002 uniquely retains one-extended-two-finite-terminal-held-wire-support with complete carrier, organization, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "organization", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  NanoWireConfinementEntryWitnesses.witnesses.map NanoWireConfinementEntryWitnesses.Witness.passed⟩
def empirical := NanoLedgerExperiment.validate specification
def independent := NanoIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := NanoWireConfinementEntryGrammar.candidates.map NanoWireConfinementEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",NanoWireConfinementEntryEvidence.registration sourceHash),("census",NanoWireConfinementEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",NanoWireConfinementEntryEvidence.closure ds),("controls",NanoWireConfinementEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.NanoWireConfinementExecution
