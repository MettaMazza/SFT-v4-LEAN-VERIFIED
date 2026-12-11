import SFT.Materials.CompMolecularDynamicsEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompMolecularDynamicsExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompMolecularDynamicsEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","COMP-010 uniquely retains particle-state-transition-boundary-dynamics with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompMolecularDynamicsEntryWitnesses.witnesses.map CompMolecularDynamicsEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompMolecularDynamicsEntryGrammar.candidates.map CompMolecularDynamicsEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompMolecularDynamicsEntryEvidence.registration sourceHash),("census",CompMolecularDynamicsEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompMolecularDynamicsEntryEvidence.closure ds),("controls",CompMolecularDynamicsEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompMolecularDynamicsExecution

namespace SFT.Materials.CompMolecularDynamicsExecution
open CompLedgerLaws

theorem transitionArityContrast {α : Type} (word : List α) :
    dynamicsRecords ["p"] [0,1] [word] "held" =
      .ok (["p"],[0,1],[word],"held",true) := by
  with_unfolding_all rfl

theorem emptyWordContrast :
    simulation "a" ["a","b"] [[]] "held" = .error "finite simulation invalid" ∧
    phaseField 2 ["a","b"] [[]] "held" = .error "phase field record invalid" ∧
    dynamics ["p"] ["a","b"] [[]] "held" =
      .ok (["p"],["a","b"],[[]],"held",true) := by
  refine ⟨?_, ?_, ?_⟩ <;> with_unfolding_all rfl
end SFT.Materials.CompMolecularDynamicsExecution
