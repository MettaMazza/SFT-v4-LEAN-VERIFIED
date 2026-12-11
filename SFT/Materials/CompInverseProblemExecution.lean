import SFT.Materials.CompInverseProblemEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
namespace SFT.Materials.CompInverseProblemExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompInverseProblemEntryEvidence.registrationData ""
 ⟨registration.claimId,"006","COMP-006 uniquely retains candidate-forward-target-unique-inverse-enumeration with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompInverseProblemEntryWitnesses.witnesses.map CompInverseProblemEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompInverseProblemEntryGrammar.candidates.map CompInverseProblemEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompInverseProblemEntryEvidence.registration sourceHash),("census",CompInverseProblemEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompInverseProblemEntryEvidence.closure ds),("controls",CompInverseProblemEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompInverseProblemExecution

namespace SFT.Materials.CompInverseProblemExecution
open CompLedgerLaws
set_option maxRecDepth 4000
theorem identityMultiplicity :
    inverseProblem ["a","a","b"] [("b","x"),("b","y"),("a","x")] "y" =
      .ok (["a","a","b"],[("b","x"),("b","y"),("a","x")],"y",["b"],true) ∧
    inverseProblem ["a","a","b"] [("b","y"),("b","y"),("a","x")] "y" =
      .error "inverse survivor not unique" := by
  constructor <;> with_unfolding_all rfl
end SFT.Materials.CompInverseProblemExecution
