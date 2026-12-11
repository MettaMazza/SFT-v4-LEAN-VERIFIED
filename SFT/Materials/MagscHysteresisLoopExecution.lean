import SFT.Materials.MagscHysteresisLoopEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscHysteresisLoopExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscHysteresisLoopEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","MAGSC-005 uniquely retains closed-forward-reverse-field-magnetization-word with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscHysteresisLoopEntryWitnesses.witnesses.map MagscHysteresisLoopEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscHysteresisLoopEntryGrammar.candidates.map MagscHysteresisLoopEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscHysteresisLoopEntryEvidence.registration sourceHash),("census",MagscHysteresisLoopEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscHysteresisLoopEntryEvidence.closure ds),("controls",MagscHysteresisLoopEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscHysteresisLoopExecution
