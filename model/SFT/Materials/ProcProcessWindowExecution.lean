import SFT.Materials.ProcProcessWindowEntryEvidence
import SFT.Materials.ProcLedgerExperiment
import SFT.Materials.ProcIndependent
namespace SFT.Materials.ProcProcessWindowExecution
open SFT.Host.Canonical
def specification : ProcLedgerExperiment.Spec :=
 let registration := ProcProcessWindowEntryEvidence.registrationData ""
 ⟨registration.claimId,"010","PROC-010 uniquely retains trial-condition-outcome-provenance-repeated-class with complete carrier, path, observation, proof, root provenance, successor closure and no extra rule.",registration.dependencies,
  (["carrier", "relation", "path", "observation", "record", "provenance", "generality", "extension"] : List String).map (fun key => (key,[false,true])),
  ProcProcessWindowEntryWitnesses.witnesses.map ProcProcessWindowEntryWitnesses.Witness.passed⟩
def empirical := ProcLedgerExperiment.validate specification
def independent := ProcIndependent.verify specification.claimId
def program (sourceHash : String) : Value :=
 let ds := ProcProcessWindowEntryGrammar.candidates.map ProcProcessWindowEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",ProcProcessWindowEntryEvidence.registration sourceHash),("census",ProcProcessWindowEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",ProcProcessWindowEntryEvidence.closure ds),("controls",ProcProcessWindowEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := SFT.Chemistry.CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.ProcProcessWindowExecution

namespace SFT.Materials.ProcProcessWindowExecution
open ProcLedgerLaws
local instance : Append String := ⟨SFT.Host.Text.append⟩
set_option maxRecDepth 8000
set_option maxHeartbeats 2000000

private theorem reverseTwo {α : Type} (a b : α) (le : α → α → Bool) (h : le a b = false) :
    SFT.MathematicsTranslation.FiniteSort.sort [a,b] le = [b,a] := by
  with_unfolding_all change SFT.MathematicsTranslation.FiniteSort.combine le 2 [a] [b] = [b,a]
  rw [SFT.MathematicsTranslation.FiniteSort.combine,h]; rfl

theorem processWindowContrasts :
    window [("a",["x"],"fail","p"),("b",["x"],"fail","q")] =
      .ok ([("a",["x"],"fail","p"),("b",["x"],"fail","q")],
        [(["x"],"fail")],true,true) ∧
    window [("a",["x"],"pass","p"),("b",["x"],"fail","q")] =
      .ok ([("a",["x"],"pass","p"),("b",["x"],"fail","q")],
        [(["x"],"fail"),(["x"],"pass")],true,false) ∧
    window [("a",["x"],"pass","p"),("a",["x"],"fail","q")] =
      .error "process window invalid" := by
  refine ⟨by with_unfolding_all rfl, ?_, by with_unfolding_all rfl⟩
  let pass : Names × String := (["x"],"pass")
  let fail : Names × String := (["x"],"fail")
  let key := classKey NanoLedgerLaws.printable
  have qx : NanoLedgerLaws.quote NanoLedgerLaws.printable "x" = "'x'" := by
    with_unfolding_all rfl
  have qp : NanoLedgerLaws.quote NanoLedgerLaws.printable "pass" = "'pass'" := by
    with_unfolding_all rfl
  have qf : NanoLedgerLaws.quote NanoLedgerLaws.printable "fail" = "'fail'" := by
    with_unfolding_all rfl
  have kp : key pass = "(('x',), 'pass')" := by with_unfolding_all rfl
  have kf : key fail = "(('x',), 'fail')" := by with_unfolding_all rfl
  have cmp : SFT.Host.CollectionOperations.textLE (key pass) (key fail) = false := by rw [kp, kf]; decide +kernel
  have hs : SFT.MathematicsTranslation.FiniteSort.sort [pass,fail]
      (fun a b => SFT.Host.CollectionOperations.textLE (key a) (key b)) = [fail,pass] := by
    exact reverseTwo pass fail (fun a b => SFT.Host.CollectionOperations.textLE (key a) (key b)) cmp
  let trials : List Trial := [("a",["x"],"pass","p"),("b",["x"],"fail","q")]
  let classes := SFT.MathematicsTranslation.FiniteSort.sort [pass,fail] (fun a b => SFT.Host.CollectionOperations.textLE (key a) (key b))
  change Except.ok (trials,classes,true,classes.any (fun x => decide ([pass,fail].count x > 1))) = _
  dsimp only [classes]
  rw [hs]
  with_unfolding_all rfl
end SFT.Materials.ProcProcessWindowExecution
