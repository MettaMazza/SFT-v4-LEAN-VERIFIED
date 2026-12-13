import SFT.Materials.MatValidGrandLockEntryEvidence
import SFT.Materials.MatValidExperiment
import SFT.Materials.MatValidIndependent
namespace SFT.Materials.MatValidGrandLockExecution
open SFT.Host.Canonical
def specification : MatValidExperiment.Spec :=
 let registration := MatValidGrandLockEntryEvidence.registrationData ""
 ⟨registration.claimId,"012",MatValidGrandLock.members,registration.dependencies,
  (["authority", "relation", "custody", "results", "closure", "formal", "controls", "extension"] : List String).map (fun key => (key,[false,true])),
  MatValidGrandLockEntryWitnesses.witnesses.map MatValidGrandLockEntryWitnesses.Witness.passed⟩
def empirical := MatValidExperiment.validate specification
def independent := MatValidIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatValidGrandLockEntryGrammar.candidates.map MatValidGrandLockEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatValidGrandLockEntryEvidence.registration sourceHash),("census",MatValidGrandLockEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatValidGrandLockEntryEvidence.closure ds),("controls",MatValidGrandLockEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatValidGrandLockExecution
