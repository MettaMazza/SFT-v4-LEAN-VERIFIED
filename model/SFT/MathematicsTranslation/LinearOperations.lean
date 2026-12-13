import Std
namespace SFT.MathematicsTranslation.Linear
abbrev Matrix := List (List Nat)
private def lookupWith {α β : Type} (found : α → β) (missing : Unit → β) :
    List α → Nat → β
  | [], _ => missing ()
  | x :: xs, i =>
    match i with
    | 0 => found x
    | j+1 => lookupWith found missing xs j

private def indexed {α : Type} [Inhabited α] (xs : List α) (i : Nat) : α :=
  lookupWith id (fun _ => panic! "invalid index") xs i

def mv (m : Matrix) (v : List Nat) := m.map fun row => (List.zipWith Nat.mul row v).sum
def mm (a b : Matrix) :=
 (List.range a.length).map fun i => (List.range b.head!.length).map fun j =>
   ((List.range b.length).map fun k => indexed (indexed a i) k * indexed (indexed b k) j).sum

def pivotStep (state : Matrix × Nat) (c : Nat) : Matrix × Nat :=
 let (rows,r) := state
 match (List.range' r (rows.length-r)).find? (fun i => indexed (indexed rows i) c % 2 == 1) with
 | none => state
 | some p =>
   let exchanged := (rows.set r (indexed rows p)).set p (indexed rows r)
   let reduced := exchanged.zipIdx.map fun (row,i) =>
     if i != r && (indexed row c) % 2 == 1 then
       List.zipWith (fun a b => (a+b)%2) row (indexed exchanged r)
     else row
   (reduced,r+1)

def rankMod2 (m : Matrix) := ((List.range m.head!.length).foldl pivotStep (m,0)).2
def orientedDet (m : Matrix) :=
 let held := indexed (indexed m 0) 0 * indexed (indexed m 1) 1
 let opposed := indexed (indexed m 0) 1 * indexed (indexed m 1) 0
 ((if held ≥ opposed then ("held",held-opposed) else ("opposed",opposed-held)),held,opposed)

-- Checked indexing preserves the source's IndexError branch on a missing coordinate.
private def sourceIndex {α : Type} (xs : List α) (i : Nat) : Except String α :=
  lookupWith .ok (fun _ => .error "IndexError") xs i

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
  pivot.elim (pure state) fun p => do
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

private theorem reverseAuxTwice {α : Type} (xs ys zs : List α) :
    (xs.reverseAux ys).reverseAux zs = ys.reverseAux (xs ++ zs) := by
  induction xs generalizing ys zs with
  | nil => rfl
  | cons x xs ih => exact ih (x::ys) zs

theorem swapReversible (m : Matrix) : m.reverse.reverse = m := by
  have h : m ++ [] = m := by
    induction m with
    | nil => rfl
    | cons row rows ih => exact congrArg (List.cons row) ih
  exact (reverseAuxTwice m [] []).trans h
theorem uniqueSolution (x y : Nat) : x+y=3 ∧ x+2*y=4 ↔ x=2 ∧ y=1 := by
  constructor
  · intro ⟨first, second⟩
    rw [Nat.two_mul, ← Nat.add_assoc, first] at second
    have shifted : y+3 = 4 := (Nat.add_comm y 3).trans second
    have one : y = 1 := Nat.succ.inj (Nat.succ.inj (Nat.succ.inj shifted))
    cases one
    exact ⟨Nat.succ.inj first, rfl⟩
  · intro ⟨hx,hy⟩
    rw [hx,hy]
    exact ⟨rfl,rfl⟩
theorem basisComposition :
    ([[1,0],[0,1]].all fun v => mv a (mv b v) == mv (mm a b) v) = true := by decide +kernel
theorem binaryKernel :
    (([0,1].flatMap fun x => [0,1].flatMap fun y => [0,1].map fun z => [x,y,z]).filter
      fun v => (mv binary v).map (· % 2) == [0,0]) = [[0,0,0],[1,1,0]] := by decide +kernel
end SFT.MathematicsTranslation.Linear
