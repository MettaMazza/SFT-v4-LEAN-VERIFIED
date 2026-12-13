import SFT.Materials.ExtCryogenicResponseEntryEvidence
import SFT.Materials.ExtLedgerExperiment
import SFT.Materials.ExtIndependent
namespace SFT.Materials.ExtCryogenicResponseExecution
open SFT.Host.Canonical
def specification : ExtLedgerExperiment.Spec :=
 let registration := ExtCryogenicResponseEntryEvidence.registrationData ""
 ⟨registration.claimId,"003","EXT-003 uniquely retains descending-positive-temperature-state-transition-path with complete carrier, condition path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ExtCryogenicResponseEntryWitnesses.witnesses.map ExtCryogenicResponseEntryWitnesses.Witness.passed⟩
def empirical := ExtLedgerExperiment.validate specification
def independent := ExtIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ExtCryogenicResponseEntryGrammar.candidates.map ExtCryogenicResponseEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ExtCryogenicResponseEntryEvidence.registration sourceHash),("census",ExtCryogenicResponseEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ExtCryogenicResponseEntryEvidence.closure ds),("controls",ExtCryogenicResponseEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ExtCryogenicResponseExecution

namespace SFT.Materials.ExtCryogenicResponseExecution
open ExtLedgerLaws
set_option maxRecDepth 4000
theorem firstFailedPair :
    cryogenic "s" [2,2,0] [] [] "m" "u" =
      .error "cryogenic steps must descend" ∧
    cryogenic "s" [2,1,0] [] [] "m" "u" =
      .error "cryogenic step must be positive" ∧
    cryogenic "s" [2,1] [] [] "m" "u" =
      .error "extreme response path invalid" := by
  refine ⟨?_, ?_, ?_⟩ <;> with_unfolding_all rfl
end SFT.Materials.ExtCryogenicResponseExecution
