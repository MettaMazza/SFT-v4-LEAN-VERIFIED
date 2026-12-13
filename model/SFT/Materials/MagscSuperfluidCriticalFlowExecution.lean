import SFT.Materials.MagscSuperfluidCriticalFlowEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscSuperfluidCriticalFlowExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscSuperfluidCriticalFlowEntryEvidence.registrationData ""
 ⟨registration.claimId,"012","MAGSC-012 uniquely retains persistent-excitation-critical-superfluid-flow with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscSuperfluidCriticalFlowEntryWitnesses.witnesses.map MagscSuperfluidCriticalFlowEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscSuperfluidCriticalFlowEntryGrammar.candidates.map MagscSuperfluidCriticalFlowEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscSuperfluidCriticalFlowEntryEvidence.registration sourceHash),("census",MagscSuperfluidCriticalFlowEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscSuperfluidCriticalFlowEntryEvidence.closure ds),("controls",MagscSuperfluidCriticalFlowEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscSuperfluidCriticalFlowExecution
