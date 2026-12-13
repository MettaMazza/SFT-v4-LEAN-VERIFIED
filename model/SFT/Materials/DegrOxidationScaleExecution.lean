import SFT.Materials.DegrOxidationScaleEntryEvidence
import SFT.Materials.DegrLedgerExperiment
import SFT.Materials.DegrIndependent
namespace SFT.Materials.DegrOxidationScaleExecution
open SFT.Host.Canonical
def specification : DegrLedgerExperiment.Spec :=
 let registration := DegrOxidationScaleEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","DEGR-001 uniquely retains initial-substrate-scale-transport-path with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  DegrOxidationScaleEntryWitnesses.witnesses.map DegrOxidationScaleEntryWitnesses.Witness.passed⟩
def empirical := DegrLedgerExperiment.validate specification
def independent := DegrIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := DegrOxidationScaleEntryGrammar.candidates.map DegrOxidationScaleEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",DegrOxidationScaleEntryEvidence.registration sourceHash),("census",DegrOxidationScaleEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",DegrOxidationScaleEntryEvidence.closure ds),("controls",DegrOxidationScaleEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.DegrOxidationScaleExecution
