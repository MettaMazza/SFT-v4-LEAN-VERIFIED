import SFT.Materials.MagscSpinGlassFreezingEntryEvidence
import SFT.Materials.MagscLedgerExperiment
import SFT.Materials.MagscIndependent
namespace SFT.Materials.MagscSpinGlassFreezingExecution
open SFT.Host.Canonical
def specification : MagscLedgerExperiment.Spec :=
 let registration := MagscSpinGlassFreezingEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","MAGSC-003 uniquely retains temperature-state-preparation-freezing-history with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  MagscSpinGlassFreezingEntryWitnesses.witnesses.map MagscSpinGlassFreezingEntryWitnesses.Witness.passed⟩
def empirical := MagscLedgerExperiment.validate specification
def independent := MagscIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := MagscSpinGlassFreezingEntryGrammar.candidates.map MagscSpinGlassFreezingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MagscSpinGlassFreezingEntryEvidence.registration sourceHash),("census",MagscSpinGlassFreezingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MagscSpinGlassFreezingEntryEvidence.closure ds),("controls",MagscSpinGlassFreezingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MagscSpinGlassFreezingExecution
