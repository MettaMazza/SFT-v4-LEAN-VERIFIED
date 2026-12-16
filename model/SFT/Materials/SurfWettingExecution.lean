import SFT.Host.RationalArithmetic
import SFT.Materials.SurfWettingEntryEvidence
import SFT.Materials.SurfLedgerExperiment
import SFT.Materials.SurfIndependent
namespace SFT.Materials.SurfWettingExecution
open scoped SFT.Host.RationalArithmetic
open SFT.Host.Canonical
def specification : SurfLedgerExperiment.Spec :=
 let registration := SurfWettingEntryEvidence.registrationData ""
 ⟨registration.claimId,"002","SURF-002 uniquely retains liquid-surface-contact-noncontact-angle-method-custody with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  SurfWettingEntryWitnesses.witnesses.map SurfWettingEntryWitnesses.Witness.passed⟩
def empirical := SurfLedgerExperiment.validate specification
def independent := SurfIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := SurfWettingEntryGrammar.candidates.map SurfWettingEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",SurfWettingEntryEvidence.registration sourceHash),("census",SurfWettingEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",SurfWettingEntryEvidence.closure ds),("controls",SurfWettingEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.SurfWettingExecution

namespace SFT.Materials.SurfWettingExecution
open scoped SFT.Host.RationalArithmetic
open SurfLedgerLaws

theorem angleIndependentContact (a : Rat) (ha : 0 < a) :
    wetting 3 2 a "water" "solid" "goniometry" =
      .ok (3,2,a,"water","solid","goniometry",MechanicalLedgerLaws.ratio 3 5,true) := by
  have hn : ¬ a ≤ 0 := fun h => Bool.noConfusion (ha.symm.trans h)
  have guard : decide (a ≤ 0) = false := decide_eq_false hn
  change (if (decide (a ≤ 0) || false) = true then Except.error "wetting record incomplete" else Except.ok (3,2,a,"water","solid","goniometry",MechanicalLedgerLaws.ratio 3 5,true)) = _
  rw [guard]; rfl

theorem conversionOrder (e : String) :
    wettingWith (fun (_ : Unit) => .error e) 0 2 () "" "" "" =
      .error "contact sites must be positive" ∧
    wettingWith (fun (_ : Unit) => .error e) 3 0 () "" "" "" =
      .error "noncontact sites must be positive" ∧
    wettingWith (fun (_ : Unit) => .error e) 3 2 () "" "" "" = .error e := by
  refine ⟨?_, ?_, ?_⟩ <;> with_unfolding_all rfl
end SFT.Materials.SurfWettingExecution
