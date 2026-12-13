import SFT.Chemistry.PolymerGrowthNetwork
import SFT.Foundation.CommonRefinement
import Init.Data.List.Perm
namespace SFT.Chemistry.PolymerGrowthPaths
open PolymerGrowthNetwork
open SFT.Foundation.Count.TraceDerivation SFT.Foundation.CommonRefinement
-- Source membership in the remaining carrier is exactly its not-yet-visited test.
theorem takeUnavailableIff (key : String) (xs : List String) : takeLabel key xs=none ↔ key∉xs := by
 induction xs with
 | nil=>
  constructor
  · intro _ h; cases h
  · intro _; rfl
 | cons a rest ih=>
  by_cases same:key=a
  · cases same
    constructor
    · intro h; rw [takeLabel,ite_eq_left rfl] at h; cases h
    · intro h; exact False.elim (h (.head _))
  · constructor
    · intro h member
      have absent : takeLabel key rest=none := by
       cases result:takeLabel key rest with
       | none=>rfl
       | some tail=>rw [takeLabel,ite_eq_right same,result] at h; cases h
      cases member with
      | head=>exact same rfl
      | tail _ member=>exact (ih.mp absent) member
    · intro absent
      have tailAbsent : key∉rest := fun member=>absent (.tail a member)
      rw [takeLabel,ite_eq_right same,ih.mpr tailAbsent]
-- A source route terminates immediately at the terminal. Every other step
-- selects a retained transition and consumes a previously unvisited state.
inductive Route (edges : List Transition) (terminal : String) : String → List String → List String → Prop where
 | finish (unseen : List String) : Route edges terminal terminal unseen []
 | step (current : String) (unseen : List String) (row : Transition)
   (tail : {rest : List String // rest.length+1=unseen.length}) (suffix : List String)
   (nonterminal : current≠terminal) (held : row∈edges.reverse) (incidence : row.source=current)
   (fresh : takeLabel row.destination unseen=some tail)
   (continuation : Route edges terminal row.destination tail.val suffix) :
   Route edges terminal current unseen (row.operation::suffix)
theorem walkSound (edges : List Transition) (terminal : String) (s : State) :
 ∀ word, word∈walk edges terminal s → Route edges terminal s.current s.unseen word := by
 apply branchOrder.wf.induction s
 intro current ih word member
 rw [walkEquation] at member
 unfold walkBody at member
 by_cases hit:current.current=terminal
 · rw [ite_eq_left hit] at member
   cases member with
   | head=>rw [hit]; exact Route.finish _
   | tail _ impossible=>cases impossible
 · rw [ite_eq_right hit] at member
   obtain ⟨row,held,branch⟩ := memFlatMapOrigin _ _ _ member
   by_cases incidence:row.source=current.current
   · rw [ite_eq_left incidence] at branch
     cases fresh:takeLabel row.destination current.unseen with
     | none=>rw [fresh] at branch; cases branch
     | some tail=>
       rw [fresh] at branch
       obtain ⟨suffix,continued,same⟩ := memMapPreimage _ _ _ branch
       cases same
       exact Route.step current.current current.unseen row tail suffix hit held incidence fresh
        (ih ⟨row.destination,tail.val⟩ (branchSmaller current row.destination tail) suffix continued)
   · rw [ite_eq_right incidence] at branch; cases branch
theorem walkComplete (edges : List Transition) (terminal current : String) (unseen word : List String)
 (route : Route edges terminal current unseen word) : word∈walk edges terminal ⟨current,unseen⟩ := by
 induction route with
 | finish unseen=>rw [terminalTrace]; exact .head _
 | step current unseen row tail suffix nonterminal held incidence fresh continuation ih=>
   rw [walkEquation]
   dsimp only [walkBody]
   rw [ite_eq_right nonterminal]
   apply memFlatMap _ _ row _ held
   rw [ite_eq_left incidence,fresh]
   exact memMap (List.cons row.operation) suffix _ ih
theorem completeRouteEnumeration (edges : List Transition) (terminal : String) (s : State) (word : List String) :
 word∈walk edges terminal s ↔ Route edges terminal s.current s.unseen word :=
 ⟨walkSound edges terminal s word,walkComplete edges terminal s.current s.unseen word⟩
-- Sorting retains the full multiset, including repeated operation traces.
theorem insertTracePermutation (word : List String) (words : List (List String)) :
 (MolecularGraphRefinement.insertRow wordLE word words).Perm (word::words) := by
 induction words with
 | nil=>exact .refl _
 | cons first rest ih=>
  unfold MolecularGraphRefinement.insertRow
  cases test:wordLE word first with
  | true=>exact .refl _
  | false=>exact List.Perm.trans (List.Perm.cons first ih) (List.Perm.swap _ _ _)
theorem sortedTracePermutation (words : List (List String)) :
 (MolecularGraphRefinement.sortedRows wordLE words).Perm words := by
 induction words with
 | nil=>exact .refl _
 | cons first rest ih=>
  exact List.Perm.trans (insertTracePermutation first (MolecularGraphRefinement.sortedRows wordLE rest))
   (List.Perm.cons first ih)
private theorem permMember {a : List String} {xs ys : List (List String)} (p : List.Perm xs ys)
 (h : a ∈ xs) : a ∈ ys := by
 induction p with
 | nil=>exact h
 | cons x p ih=>cases h with
   | head=>exact List.Mem.head _
   | tail _ h=>exact List.Mem.tail _ (ih h)
 | swap x y rest=>cases h with
   | head=>exact List.Mem.tail _ (List.Mem.head _)
   | tail _ h=>cases h with
     | head=>exact List.Mem.head _
     | tail _ h=>exact List.Mem.tail _ (List.Mem.tail _ h)
 | trans p q ih jq=>exact jq (ih h)
theorem sortedRoutesExactly (edges : List Transition) (terminal : String) (state : State) (word : List String) :
 word∈MolecularGraphRefinement.sortedRows wordLE (walk edges terminal state) ↔
 Route edges terminal state.current state.unseen word := by
 constructor
 · intro member
   exact walkSound edges terminal state word (permMember (sortedTracePermutation _) member)
 · intro route
   exact permMember (sortedTracePermutation _).symm (walkComplete edges terminal state.current state.unseen word route)
theorem exportedPathsExactly (network : Network) (source terminal : String)
 (tail : {rest : List String // rest.length+1=network.states.length})
 (guard : (!(SFT.Mathematics.DiscreteObjects.has network.states source) || !(SFT.Mathematics.DiscreteObjects.has network.states terminal))=false)
 (initial : takeLabel source network.states=some tail) :
 paths network source terminal = .ok (MolecularGraphRefinement.sortedRows wordLE (walk network.transitions terminal ⟨source,tail.val⟩)) := by
 unfold paths
 rw [guard]
 change (match takeLabel source network.states with
  | none=>Except.error "path endpoints are outside the polymer network"
  | some rest=>Except.ok (MolecularGraphRefinement.sortedRows wordLE (walk network.transitions terminal ⟨source,rest.val⟩))) = _
 rw [initial]
end SFT.Chemistry.PolymerGrowthPaths
