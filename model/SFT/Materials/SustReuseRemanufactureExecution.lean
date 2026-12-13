import SFT.Materials.SustReuseRemanufactureEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
namespace SFT.Materials.SustReuseRemanufactureExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustReuseRemanufactureEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","SUST-003 uniquely retains identity-state-operation-inspection-reuse-path with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustReuseRemanufactureEntryWitnesses.witnesses.map SustReuseRemanufactureEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustReuseRemanufactureEntryGrammar.candidates.map SustReuseRemanufactureEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustReuseRemanufactureEntryEvidence.registration sourceHash),("census",SustReuseRemanufactureEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustReuseRemanufactureEntryEvidence.closure ds),("controls",SustReuseRemanufactureEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustReuseRemanufactureExecution
