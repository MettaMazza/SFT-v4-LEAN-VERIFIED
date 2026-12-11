import SFT.Materials.SustEndOfLifeEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustEndOfLifeExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustEndOfLifeEntryEvidence.registrationData ""
 ⟨registration.claimId,"009","SUST-009 uniquely retains identity-material-fate-residual-source-boundary-custody with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustEndOfLifeEntryWitnesses.witnesses.map SustEndOfLifeEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustEndOfLifeEntryGrammar.candidates.map SustEndOfLifeEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustEndOfLifeEntryEvidence.registration sourceHash),("census",SustEndOfLifeEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustEndOfLifeEntryEvidence.closure ds),("controls",SustEndOfLifeEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustEndOfLifeExecution
