import SFT.Materials.OptNonlinearMixingEntryEvidence
import SFT.Materials.OptLedgerExperiment
import SFT.Materials.OptIndependent
namespace SFT.Materials.OptNonlinearMixingExecution
open SFT.Host.Canonical
def specification : OptLedgerExperiment.Spec :=
 let registration := OptNonlinearMixingEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","OPT-006 uniquely retains input-output-polarization-sum-difference-harmonic-mixing with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  OptNonlinearMixingEntryWitnesses.witnesses.map OptNonlinearMixingEntryWitnesses.Witness.passed⟩
def empirical := OptLedgerExperiment.validate specification
def independent := OptIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := OptNonlinearMixingEntryGrammar.candidates.map OptNonlinearMixingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",OptNonlinearMixingEntryEvidence.registration sourceHash),("census",OptNonlinearMixingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",OptNonlinearMixingEntryEvidence.closure ds),("controls",OptNonlinearMixingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.OptNonlinearMixingExecution

namespace SFT.Materials.OptNonlinearMixingExecution
open OptLedgerLaws
set_option maxRecDepth 4000
set_option maxHeartbeats 1000000

theorem differenceBothOrders :
    mixing [5,2] 3 "positive-difference" ["p","s","p"] =
      .ok ([5,2],3,"positive-difference",["p","s","p"],true) ∧
    mixing [2,5] 3 "positive-difference" ["s","p","p"] =
      .ok ([2,5],3,"positive-difference",["s","p","p"],true) := by
  constructor <;> with_unfolding_all rfl

theorem harmonicMultiplicity :
    mixing [2,2,2] 6 "harmonic" ["p","p","p","s"] =
      .ok ([2,2,2],6,"harmonic",["p","p","p","s"],true) ∧
    mixing [1,2,3] 6 "harmonic" ["p","p","p","s"] =
      .error "mixing relation does not close" ∧
    mixing [1,2,3] 6 "sum" ["p","p","p","s"] =
      .ok ([1,2,3],6,"sum",["p","p","p","s"],true) := by
  refine ⟨?_, ?_, ?_⟩ <;> with_unfolding_all rfl

theorem supportPrecedesRelation :
    mixing [2,3] 5 "other" ["p","s"] = .error "mixing support incomplete" ∧
    mixing [2,3] 5 "other" ["p","s","p"] = .error "mixing relation held" := by
  constructor <;> with_unfolding_all rfl
end SFT.Materials.OptNonlinearMixingExecution
