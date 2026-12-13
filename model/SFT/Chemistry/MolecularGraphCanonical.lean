import SFT.Chemistry.MolecularGraphRefinement
namespace SFT.Chemistry.MolecularGraphCanonical
open MolecularGraphCarrier MolecularGraphEnumeration MolecularGraphRefinement
-- Exact control states of the original _refined_cells while loop.
-- A step count observes execution; it is not a source acceptance condition.
set_option genInjectivity false in
inductive State where
 | initial
 | refining (colours : List Nat)
 | finished (partition : List (List Nat))

theorem _root_.SFT.Chemistry.MolecularGraphCanonical.State.refining.inj : ∀ {colours colours_1 : List Nat},
  SFT.Chemistry.MolecularGraphCanonical.State.refining colours =
      SFT.Chemistry.MolecularGraphCanonical.State.refining colours_1 →
    colours = colours_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.MolecularGraphCanonical.State.refining.inj_iff : ∀ (colours colours_1 : List Nat),
  SFT.Chemistry.MolecularGraphCanonical.State.refining colours =
      SFT.Chemistry.MolecularGraphCanonical.State.refining colours_1 ↔
    colours = colours_1 := by
  intros
  constructor
  · exact SFT.Chemistry.MolecularGraphCanonical.State.refining.inj
  · rintro rfl
    rfl

theorem _root_.SFT.Chemistry.MolecularGraphCanonical.State.finished.inj : ∀ {partition partition_1 : List (List Nat)},
  SFT.Chemistry.MolecularGraphCanonical.State.finished partition =
      SFT.Chemistry.MolecularGraphCanonical.State.finished partition_1 →
    partition = partition_1 := by
  intros
  rename_i h
  cases h
  repeat' first | exact rfl | apply And.intro

theorem _root_.SFT.Chemistry.MolecularGraphCanonical.State.finished.inj_iff : ∀ (partition partition_1 : List (List Nat)),
  SFT.Chemistry.MolecularGraphCanonical.State.finished partition =
      SFT.Chemistry.MolecularGraphCanonical.State.finished partition_1 ↔
    partition = partition_1 := by
  intros
  constructor
  · exact SFT.Chemistry.MolecularGraphCanonical.State.finished.inj
  · rintro rfl
    rfl

def step (graph : Graph) : State → State
 | .initial =>
  let next := initialSuccessor graph
  if initialStable graph next then .finished (cells next) else .refining next
 | .refining colours =>
  let next := successor graph colours
  if stable colours next then .finished (cells next) else .refining next
 | .finished partition => .finished partition

def runSteps (graph : Graph) : Nat → State → State
 | 0,state => state
 | n+1,state => runSteps graph n (step graph state)

def defaultEnumerationLimit : SFT.Physics.CapabilityValues.PositiveCount := ⟨1000000,by decide⟩
-- None means the observed execution prefix has not returned. It is not an
-- additional error or resource limit in canonical_graph_code.
def canonicalGraphCodeAt (graph : Graph) (steps : Nat)
 (enumerationLimit : SFT.Physics.CapabilityValues.PositiveCount := defaultEnumerationLimit) : Option (Except String Code) :=
 match runSteps graph steps .initial with
 | .initial | .refining _ => none
 | .finished partition => some (enumerateCode graph partition enumerationLimit)

def graphIsomorphicAt (left right : Graph) (steps : Nat) : Option (Except String Bool) :=
 match canonicalGraphCodeAt left steps with
 | none=>none
 | some (.error e)=>some (.error e)
 | some (.ok a)=>match canonicalGraphCodeAt right steps with
  | none=>none
  | some (.error e)=>some (.error e)
  | some (.ok b)=>some (.ok (codeLE a b && codeLE b a))

theorem finishedStep (graph : Graph) (partition : List (List Nat)) :
 step graph (.finished partition) = .finished partition := rfl

theorem finishedRun (graph : Graph) (n : Nat) (partition : List (List Nat)) :
 runSteps graph n (.finished partition) = .finished partition := by
 induction n with
 | zero=>rfl
 | succ n ih=>exact ih

theorem runAppend (graph : Graph) (n m : Nat) (state : State) :
 runSteps graph (n+m) state = runSteps graph m (runSteps graph n state) := by
 induction n generalizing state with
 | zero=>rw [Nat.zero_add]; rfl
 | succ n ih=>
  rw [Nat.succ_add]
  exact ih (step graph state)

theorem returnedPartitionPersists (graph : Graph) (n extra : Nat) (partition : List (List Nat))
 (returned : runSteps graph n .initial = .finished partition) :
 runSteps graph (n+extra) .initial = .finished partition := by
 rw [runAppend,returned,finishedRun]

theorem returnedCodeUsesOriginalEnumeration (graph : Graph) (n : Nat) (partition : List (List Nat))
 (limit : SFT.Physics.CapabilityValues.PositiveCount)
 (returned : runSteps graph n .initial = .finished partition) :
 canonicalGraphCodeAt graph n limit = some (enumerateCode graph partition limit) := by
 unfold canonicalGraphCodeAt
 rw [returned]

theorem initialStopRetainsSuccessor (graph : Graph)
 (stop : initialStable graph (initialSuccessor graph) = true) :
 step graph .initial = .finished (cells (initialSuccessor graph)) := by
 change (if initialStable graph (initialSuccessor graph) = true then
  State.finished (cells (initialSuccessor graph)) else State.refining (initialSuccessor graph)) = _
 rw [if_pos stop]

theorem laterStopRetainsSuccessor (graph : Graph) (colours : List Nat)
 (stop : stable colours (successor graph colours) = true) :
 step graph (.refining colours) = .finished (cells (successor graph colours)) := by
 change (if stable colours (successor graph colours) = true then
  State.finished (cells (successor graph colours)) else State.refining (successor graph colours)) = _
 rw [if_pos stop]
end SFT.Chemistry.MolecularGraphCanonical
