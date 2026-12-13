import SFT.Materials.ClassFunctionallyGradedEntryEvidence
import SFT.Materials.ClassLedgerExperiment
import SFT.Materials.ClassIndependent
namespace SFT.Materials.ClassFunctionallyGradedExecution
open SFT.Host.Canonical
def specification : ClassLedgerExperiment.Spec :=
 let registration := ClassFunctionallyGradedEntryEvidence.registrationData ""
 ⟨registration.claimId,"011","CLASS-011 uniquely retains ordered-layer-adjacency-property-gradient with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ClassFunctionallyGradedEntryWitnesses.witnesses.map ClassFunctionallyGradedEntryWitnesses.Witness.passed⟩
def empirical := ClassLedgerExperiment.validate specification
def independent := ClassIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ClassFunctionallyGradedEntryGrammar.candidates.map ClassFunctionallyGradedEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ClassFunctionallyGradedEntryEvidence.registration sourceHash),("census",ClassFunctionallyGradedEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ClassFunctionallyGradedEntryEvidence.closure ds),("controls",ClassFunctionallyGradedEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ClassFunctionallyGradedExecution

namespace SFT.Materials.ClassFunctionallyGradedExecution
open ClassLedgerLaws
set_option maxRecDepth 4000

theorem equalEndpointsDifferentDisposition :
    graded ["a","b","c"] [2,5,2] =
      .ok (["a","b","c"],[2,5,2],[("a","b"),("b","c")],MechanicalLedgerLaws.ratio 2 2,true) ∧
    graded ["a","b","c"] [2,2,2] = .error "gradient absent" := by
  constructor <;> with_unfolding_all rfl
end SFT.Materials.ClassFunctionallyGradedExecution
