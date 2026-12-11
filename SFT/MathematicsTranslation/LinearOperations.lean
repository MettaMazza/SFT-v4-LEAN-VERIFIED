import Std
namespace SFT.MathematicsTranslation.Linear
abbrev Matrix := List (List Nat)
def mv (m : Matrix) (v : List Nat) := m.map fun row => (List.zipWith Nat.mul row v).sum
def mm (a b : Matrix) :=
 (List.range a.length).map fun i => (List.range b.head!.length).map fun j =>
   ((List.range b.length).map fun k => a[i]![k]! * b[k]![j]!).sum

def pivotStep (state : Matrix × Nat) (c : Nat) : Matrix × Nat :=
 let (rows,r) := state
 match (List.range' r (rows.length-r)).find? (fun i => rows[i]![c]! % 2 == 1) with
 | none => state
 | some p =>
   let exchanged := (rows.set r rows[p]!).set p rows[r]!
   let reduced := exchanged.zipIdx.map fun (row,i) =>
     if i != r && row[c]! % 2 == 1 then
       List.zipWith (fun a b => (a+b)%2) row exchanged[r]!
     else row
   (reduced,r+1)

def rankMod2 (m : Matrix) := ((List.range m.head!.length).foldl pivotStep (m,0)).2
def orientedDet (m : Matrix) :=
 let held := m[0]![0]! * m[1]![1]!
 let opposed := m[0]![1]! * m[1]![0]!
 ((if held ≥ opposed then ("held",held-opposed) else ("opposed",opposed-held)),held,opposed)

-- Checked indexing preserves the source's IndexError branch on a missing coordinate.
private def sourceIndex {α : Type} (xs : List α) (i : Nat) : Except String α :=
  match xs[i]? with
  | some x => .ok x
  | none => .error "IndexError"

def sourceProduct (a b : Matrix) : Except String Matrix :=
  a.mapM fun row => do
    let first ← sourceIndex b 0
    (List.range first.length).mapM fun j => do
      let terms ← b.zipIdx.mapM fun (right,k) => do
        let x ← sourceIndex row k
        let y ← sourceIndex right j
        pure (x*y)
      pure terms.sum

private def sourcePivot (state : Matrix × Nat) (c : Nat) : Except String (Matrix × Nat) := do
  let (rows,r) := state
  let pivot ← (List.range' r (rows.length-r)).findM? fun i => do
    let row ← sourceIndex rows i
    return (← sourceIndex row c) % 2 == 1
  let some p := pivot | return state
  let pivotRow ← sourceIndex rows p
  let old ← sourceIndex rows r
  let exchanged := (rows.set r pivotRow).set p old
  let reduced ← exchanged.zipIdx.mapM fun (row,i) => do
    if i == r then return row
    let x ← sourceIndex row c
    if x % 2 == 1 then return List.zipWith (fun a b => (a+b)%2) row pivotRow
    return row
  return (reduced,r+1)

def sourceRankMod2 (m : Matrix) : Except String Nat := do
  let first ← sourceIndex m 0
  let state ← (List.range first.length).foldlM sourcePivot (m,0)
  return state.2

def sourceOrientedDet (m : Matrix) : Except String ((String × Nat) × Nat × Nat) := do
  let first ← sourceIndex m 0
  let x ← sourceIndex first 0
  let second ← sourceIndex m 1
  let y ← sourceIndex second 1
  let held := x*y
  let u ← sourceIndex first 1
  let v ← sourceIndex second 0
  let opposed := u*v
  return ((if held ≥ opposed then ("held",held-opposed) else ("opposed",opposed-held)),held,opposed)

def a : Matrix := [[2,0],[0,3]]
def b : Matrix := [[1,1],[1,0]]
def binary : Matrix := [[1,1,0],[0,0,1]]
def observation001 := List.zipWith Nat.add [1,2,3] [2,1,1] == [3,3,4]
def observation002 := mv a (mv b [1,2]) == [6,3] && (sourceProduct a b).toOption == some [[2,2],[3,0]]
def observation003 := [[1,2],[3,4]].reverse == [[3,4],[1,2]]
def observation004 := (sourceRankMod2 binary).toOption == some 2 && (sourceRankMod2 binary).toOption.map (3-·) == some 1
def observation005 := (sourceOrientedDet [[1,2],[3,4]]).toOption == some (("opposed",2),4,6)
def observation006 :=
 (((List.range' 1 4).flatMap fun x => (List.range' 1 4).map fun y => (x,y)).filter
   fun (x,y) => x+y == 3 && x+2*y == 4) == [(2,1)]

theorem swapReversible (m : Matrix) : m.reverse.reverse = m := List.reverse_reverse m
theorem uniqueSolution (x y : Nat) : x+y=3 ∧ x+2*y=4 ↔ x=2 ∧ y=1 := by omega
theorem basisComposition :
    ([[1,0],[0,1]].all fun v => mv a (mv b v) == mv (mm a b) v) = true := by decide +kernel
theorem binaryKernel :
    (([0,1].flatMap fun x => [0,1].flatMap fun y => [0,1].map fun z => [x,y,z]).filter
      fun v => (mv binary v).map (· % 2) == [0,0]) = [[0,0,0],[1,1,0]] := by decide +kernel
end SFT.MathematicsTranslation.Linear
