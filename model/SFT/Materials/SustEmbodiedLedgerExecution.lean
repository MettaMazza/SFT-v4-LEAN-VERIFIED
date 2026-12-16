import SFT.Host.RationalArithmetic
import SFT.Materials.SustEmbodiedLedgerEntryEvidence
import SFT.Materials.SustLedgerExperiment
import SFT.Materials.SustIndependent
open scoped SFT.Host.RationalArithmetic
namespace SFT.Materials.SustEmbodiedLedgerExecution
open SFT.Host.Canonical
def specification : SustLedgerExperiment.Spec :=
 let registration := SustEmbodiedLedgerEntryEvidence.registrationData ""
 ⟨registration.claimId,"001","SUST-001 uniquely retains identity-kind-positive-amount-source-scope-ledger with complete carrier, lifecycle path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SustEmbodiedLedgerEntryWitnesses.witnesses.map SustEmbodiedLedgerEntryWitnesses.Witness.passed⟩
def empirical := SustLedgerExperiment.validate specification
def independent := SustIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SustEmbodiedLedgerEntryGrammar.candidates.map SustEmbodiedLedgerEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SustEmbodiedLedgerEntryEvidence.registration sourceHash),("census",SustEmbodiedLedgerEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SustEmbodiedLedgerEntryEvidence.closure ds),("controls",SustEmbodiedLedgerEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SustEmbodiedLedgerExecution

namespace SFT.Materials.SustEmbodiedLedgerExecution
open SustLedgerLaws
theorem conversionBeforeCustody (e : String) :
    embodiedWith (fun n : Nat => if n == 0 then .ok 0 else .error e)
      [("a","material",0,"s"),("a","energy",1,"s")] "" = .error e := by
  with_unfolding_all rfl
end SFT.Materials.SustEmbodiedLedgerExecution
