import SFT.Host.RationalArithmetic
import SFT.Materials.CompErrorLedgerEntryEvidence
import SFT.Materials.CompLedgerExperiment
import SFT.Materials.CompIndependent
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.CompErrorLedgerExecution
open SFT.Host.Canonical
def specification : CompLedgerExperiment.Spec :=
 let registration := CompErrorLedgerEntryEvidence.registrationData ""
 ⟨registration.claimId,"005","COMP-005 uniquely retains positive-component-total-scope-error-ledger with complete carrier, trace, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "trace", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  CompErrorLedgerEntryWitnesses.witnesses.map CompErrorLedgerEntryWitnesses.Witness.passed⟩
def empirical := CompLedgerExperiment.validate specification
def independent := CompIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := CompErrorLedgerEntryGrammar.candidates.map CompErrorLedgerEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",CompErrorLedgerEntryEvidence.registration sourceHash),("census",CompErrorLedgerEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",CompErrorLedgerEntryEvidence.closure ds),("controls",CompErrorLedgerEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.CompErrorLedgerExecution

namespace SFT.Materials.CompErrorLedgerExecution
open CompLedgerLaws

theorem conversionBeforeAdmission (e f : String) :
    errorsWith (fun _ => .error e) (fun _ => .error f) [()] () "" = .error e ∧
    errorsWith (fun _ => .ok 0) (fun _ => .error f) [()] () "" = .error f ∧
    errorsWith (fun (_ : Unit) => .ok 0) (fun _ => .error f) [] () "" = .error f := by
  refine ⟨?_, ?_, ?_⟩ <;> with_unfolding_all rfl
end SFT.Materials.CompErrorLedgerExecution
