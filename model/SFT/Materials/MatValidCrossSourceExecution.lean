import SFT.Materials.MatValidCrossSourceEntryEvidence
import SFT.Materials.MatValidExperiment
import SFT.Materials.MatValidIndependent
namespace SFT.Materials.MatValidCrossSourceExecution
open SFT.Host.Canonical
def specification : MatValidExperiment.Spec :=
 let registration := MatValidCrossSourceEntryEvidence.registrationData ""
 ⟨registration.claimId,"010",MatValidCrossSource.members,registration.dependencies,
  (["authority", "relation", "custody", "results", "closure", "formal", "controls", "extension"] : List String).map (fun key => (key,[false,true])),
  MatValidCrossSourceEntryWitnesses.witnesses.map MatValidCrossSourceEntryWitnesses.Witness.passed⟩
def empirical := MatValidExperiment.validate specification
def independent := MatValidIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatValidCrossSourceEntryGrammar.candidates.map MatValidCrossSourceEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatValidCrossSourceEntryEvidence.registration sourceHash),("census",MatValidCrossSourceEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatValidCrossSourceEntryEvidence.closure ds),("controls",MatValidCrossSourceEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatValidCrossSourceExecution
