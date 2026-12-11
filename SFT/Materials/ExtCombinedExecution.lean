import SFT.Materials.ExtCombinedEntryEvidence
import SFT.Materials.ExtLedgerExperiment
import SFT.Materials.ExtIndependent
namespace SFT.Materials.ExtCombinedExecution
open SFT.Host.Canonical
def specification : ExtLedgerExperiment.Spec :=
 let registration := ExtCombinedEntryEvidence.registrationData ""
 ⟨registration.claimId,"008","EXT-008 uniquely retains joint-named-condition-state-transition-path with complete carrier, condition path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ExtCombinedEntryWitnesses.witnesses.map ExtCombinedEntryWitnesses.Witness.passed⟩
def empirical := ExtLedgerExperiment.validate specification
def independent := ExtIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ExtCombinedEntryGrammar.candidates.map ExtCombinedEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ExtCombinedEntryEvidence.registration sourceHash),("census",ExtCombinedEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ExtCombinedEntryEvidence.closure ds),("controls",ExtCombinedEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ExtCombinedExecution

namespace SFT.Materials.ExtCombinedExecution
open ExtLedgerLaws
set_option maxRecDepth 4000
theorem retainedMatrix :
    combinedRecords (fun u : Nat => u == 0) "s" ["p","t"] [[7,4],[7,4]]
      [5,6] [["x","y"]] "m" 2 =
      .ok (⟨"s",[[7,4],[7,4]],[5,6],[["x","y"]],"m",2,true⟩,["p","t"],true) := by
  with_unfolding_all rfl
end SFT.Materials.ExtCombinedExecution
