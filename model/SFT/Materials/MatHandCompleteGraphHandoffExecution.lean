import SFT.Materials.MatHandReachability
import SFT.Materials.MatHandCompleteGraphHandoffEntryEvidence
import SFT.Materials.MatHandExperiment
import SFT.Materials.MatHandIndependent
namespace SFT.Materials.MatHandCompleteGraphHandoffExecution
open SFT.Chemistry SFT.Host.Canonical
def specification : MatHandExperiment.Spec :=
 let registration := MatHandCompleteGraphHandoffEntryEvidence.registrationData ""
 ⟨registration.claimId,"006",MatHandCompleteGraphHandoff.paired,registration.dependencies,
  (["subject", "ownership", "relation", "dependency", "records", "custody", "falsification", "extension"] : List String).map (fun key => (key,[false,true])),
  MatHandCompleteGraphHandoffEntryWitnesses.witnesses.map MatHandCompleteGraphHandoffEntryWitnesses.Witness.passed⟩
def empirical := MatHandExperiment.validate specification
def independent := MatHandIndependent.verify specification.number
def program (sourceHash : String) : Value :=
 let ds := MatHandCompleteGraphHandoffEntryGrammar.candidates.map MatHandCompleteGraphHandoffEntryEvidence.decisionData
 .object [("engine_id",.text "sft-v3-single-admission-engine/1"),
  ("registration",MatHandCompleteGraphHandoffEntryEvidence.registration sourceHash),("census",MatHandCompleteGraphHandoffEntryEvidence.census),
  ("decisions",.array (ds.map SFT.Engine.decisionValue)),
  ("closure",MatHandCompleteGraphHandoffEntryEvidence.closure ds),("controls",MatHandCompleteGraphHandoffEntryControls.runControls sourceHash)]
def derivationSeal (sourceHash : String) := CanonicalExecutionChunks.identity (program sourceHash)
end SFT.Materials.MatHandCompleteGraphHandoffExecution

namespace SFT.Materials.MatHandReachability
open SFT.Chemistry

private theorem endNil {α : Type} (xs : List α) : xs ++ [] = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact congrArg (List.cons x) ih
private theorem assocRows {α : Type} (xs ys zs : List α) : (xs ++ ys) ++ zs = xs ++ (ys ++ zs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => exact congrArg (List.cons x) ih
private theorem reverseRows {α : Type} (xs : List α) : List.Perm xs.reverse xs := by
  have aux (ys : List α) : ∀ acc, List.Perm (List.reverseAux ys acc) (ys ++ acc) := by
    induction ys with
    | nil => intro acc; exact .refl _
    | cons x ys ih =>
      intro acc
      exact (ih (x::acc)).trans List.perm_middle
  have h := aux xs []
  rw [endNil] at h
  exact h
private theorem splitRows {α : Type} (f : α → Bool) (xs : List α) :
    List.Perm ((xs.partition f).1 ++ (xs.partition f).2) xs := by
  have aux (ys : List α) : ∀ a b : List α,
      List.Perm ((List.partition.loop f ys (a,b)).1 ++ (List.partition.loop f ys (a,b)).2) (ys ++ (a ++ b)) := by
    induction ys with
    | nil => intro a b; exact (reverseRows a).append (reverseRows b)
    | cons x ys ih =>
      intro a b
      rw [List.partition.loop.eq_2]
      cases f x with
      | true => exact (ih (x::a) b).trans List.perm_middle
      | false =>
        exact (ih a (x::b)).trans ((List.Perm.append_left ys List.perm_middle).trans List.perm_middle)
  have h := aux xs [] []
  change List.Perm _ (xs ++ []) at h
  rw [endNil] at h
  exact h
theorem orderRowsPreserves (fuel : Nat) (pending done result : List HandoffGraph.Row)
    (h : orderRows pending done fuel = .ok result) :
    List.Perm result (done ++ pending) := by
  induction fuel generalizing pending done with
  | zero =>
    cases pending with
    | nil => cases Except.ok.inj h; rw [endNil]
    | cons _ _ => cases h
  | succ n ih =>
    cases pending with
    | nil => cases Except.ok.inj h; rw [endNil]
    | cons x xs =>
      let ready := fun r : HandoffGraph.Row => r.deps.all (done.map HandoffGraph.Row.id).contains
      let groups := (x :: xs).partition ready
      change (if groups.1.isEmpty then Except.error "cycle or missing dependency in ownership graph"
              else orderRows groups.2 (done ++ groups.1) n) = .ok result at h
      by_cases empty : groups.1.isEmpty = true
      · rw [ite_eq_left empty] at h; cases h
      · rw [ite_eq_right empty] at h
        have step := ih groups.2 (done ++ groups.1) h
        rw [assocRows] at step
        exact step.trans (List.Perm.append_left done (splitRows ready (x::xs)))
end SFT.Materials.MatHandReachability
