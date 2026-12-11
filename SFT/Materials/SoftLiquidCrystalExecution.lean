import SFT.Materials.SoftLiquidCrystalEntryEvidence
import SFT.Materials.SoftLedgerExperiment
import SFT.Materials.SoftIndependent
namespace SFT.Materials.SoftLiquidCrystalExecution
open SFT.Host.Canonical
def specification : SoftLedgerExperiment.Spec :=
 let registration := SoftLiquidCrystalEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","SOFT-004 uniquely retains orientation-part-phase-defect-liquid-crystal-order with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SoftLiquidCrystalEntryWitnesses.witnesses.map SoftLiquidCrystalEntryWitnesses.Witness.passed⟩
def empirical := SoftLedgerExperiment.validate specification
def independent := SoftIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SoftLiquidCrystalEntryGrammar.candidates.map SoftLiquidCrystalEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SoftLiquidCrystalEntryEvidence.registration sourceHash),("census",SoftLiquidCrystalEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SoftLiquidCrystalEntryEvidence.closure ds),("controls",SoftLiquidCrystalEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SoftLiquidCrystalExecution
