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

theorem orderRowsPreserves (fuel : Nat) (pending done result : List HandoffGraph.Row)
    (h : orderRows pending done fuel = .ok result) :
    List.Perm result (done ++ pending) := by
  induction fuel generalizing pending done with
  | zero =>
    cases pending <;> simp [orderRows] at h
    subst result
    simp
  | succ n ih =>
    cases pending with
    | nil =>
      simp [orderRows] at h
      subst result
      simp
    | cons x xs =>
      let ready := fun r : HandoffGraph.Row =>
        r.deps.all (done.map HandoffGraph.Row.id).contains
      let groups := (x :: xs).partition ready
      have partitioned : List.Perm (groups.1 ++ groups.2) (x :: xs) := by
        unfold groups
        rw [List.partition_eq_filter_filter]
        exact List.filter_append_perm ready (x :: xs)
      rw [orderRows] at h
      change (if groups.1.isEmpty then Except.error "cycle or missing dependency in ownership graph"
              else orderRows groups.2 (done ++ groups.1) n) = .ok result at h
      split at h
      · contradiction
      · have step := ih groups.2 (done ++ groups.1) h
        rw [List.append_assoc] at step
        exact step.trans (List.Perm.append_left done partitioned)
end SFT.Materials.MatHandReachability
