import SFT.MathematicsTranslation.GraphOperations

namespace SFT.MathematicsTranslation.Graph.FiniteIncidences
open CombEnumeration

private def adjacent (edges : List Edge) (a b : Nat) :=
  edges.contains (a,b) || edges.contains (b,a)

private def closesCycle (xs : List Nat) : Bool :=
  match xs with
  | [] => false
  | first :: rest =>
    (xs.zip (rest ++ [first])).all fun (a,b) => adjacent c4 a b

def cyclesOfLength (n : Nat) :=
  ((permutations n vertices).filter closesCycle).filter (fun _ => decide (3 ≤ n))

theorem triangleAbsent : cyclesOfLength 3 = [] := by decide +kernel
theorem fourCyclePresent : vertices ∈ cyclesOfLength 4 := .head _

theorem leastCycle (n : Nat) (hn : (cyclesOfLength n).isEmpty = false) : 4 ≤ n := by
  cases n with
  | zero => cases hn
  | succ n =>
    cases n with
    | zero => cases hn
    | succ n =>
      cases n with
      | zero => cases hn
      | succ n =>
        cases n with
        | zero => cases hn
        | succ n =>
          exact Nat.succ_le_succ (Nat.succ_le_succ (Nat.succ_le_succ (Nat.succ_le_succ (Nat.zero_le n))))

def spanningCandidates := choose 3 (edgesOf vertices)
def isolated (es : List Edge) := vertices.filter fun v =>
  es.all fun (a,b) => v != a && v != b

theorem spanningSeparation :
    spanningCandidates.all (fun es => connected vertices es == (isolated es).isEmpty) = true := by
  decide +kernel

theorem isolatedCounts :
    (vertices.map fun v => (spanningCandidates.filter (fun es => isolated es == [v])).length) =
      [1,1,1,1] := by decide +kernel

theorem spanningCounts :
    spanningCandidates.length = 20 ∧
    (spanningCandidates.filter fun es => !(isolated es).isEmpty).length = 4 ∧
    (spanningCandidates.filter (connected vertices)).length = 16 := by decide +kernel

def faces := choose 3 vertices

theorem faceBoundaryCounts :
    (faces.map fun face => (edgesOf face).length) = [3,3,3,3] ∧
    ((edgesOf vertices).map fun edge => (faces.filter fun face => (edgesOf face).contains edge).length)
      = [2,2,2,2,2,2] := by decide +kernel

theorem tetrahedralEuler :
    (vertices.length : Int) - (edgesOf vertices).length + faces.length = 2 := by decide +kernel

end SFT.MathematicsTranslation.Graph.FiniteIncidences
