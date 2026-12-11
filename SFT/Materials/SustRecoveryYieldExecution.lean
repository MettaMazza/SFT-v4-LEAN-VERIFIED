import SFT.Materials.SustRecoveryYieldEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustRecoveryYieldExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustRecoveryYieldEntryEvidence.registrationData ""
 ⟨registration.claimId,"004","SUST-004 uniquely retains positive-feed-recovered-residual-method-scope-partition with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustRecoveryYieldEntryWitnesses.witnesses.map SustRecoveryYieldEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustRecoveryYieldEntryGrammar.candidates.map SustRecoveryYieldEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustRecoveryYieldEntryEvidence.registration sourceHash),("census",SustRecoveryYieldEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustRecoveryYieldEntryEvidence.closure ds),("controls",SustRecoveryYieldEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustRecoveryYieldExecution
