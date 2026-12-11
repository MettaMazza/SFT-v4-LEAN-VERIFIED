import SFT.Materials.MagscCoherenceLengthEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscCoherenceLengthExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscCoherenceLengthEntryEvidence.registrationData ""
 ⟨registration.claimId,"011","MAGSC-011 uniquely retains coherence-penetration-type-boundary with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscCoherenceLengthEntryWitnesses.witnesses.map MagscCoherenceLengthEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscCoherenceLengthEntryGrammar.candidates.map MagscCoherenceLengthEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscCoherenceLengthEntryEvidence.registration sourceHash),("census",MagscCoherenceLengthEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscCoherenceLengthEntryEvidence.closure ds),("controls",MagscCoherenceLengthEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscCoherenceLengthExecution
