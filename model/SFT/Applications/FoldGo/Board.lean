import SFT.Applications.FoldChess.Driver
namespace SFT.Applications.FoldGo

set_option genInjectivity false in
structure GoBoard where
 size : Nat := 9
 cells : Array Nat := (List.replicate 81 0).toArray
 koSquare : Option Nat := none
 history : List String := []

theorem GoBoard.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : GoBoard.mk x0 x1 x2 x3 = GoBoard.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem GoBoard.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : GoBoard.mk x0 x1 x2 x3 = GoBoard.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact GoBoard.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def emptyBoard (size : Nat := 9) : GoBoard :=
 {size,cells := (List.replicate (size*size) 0).toArray}

def copyBoard (board : GoBoard) : GoBoard := board

def neighbors (board : GoBoard) (idx : Nat) : List Nat :=
 let row := Int.ofNat (idx/board.size)
 let col := Int.ofNat (idx%board.size)
 ([(-1,0),(1,0),(0,-1),(0,1)] : List (Int×Int)).filterMap fun (dr,dc) =>
  let nr := row+dr
  let nc := col+dc
  if 0 ≤ nr ∧ nr < Int.ofNat board.size ∧ 0 ≤ nc ∧ nc < Int.ofNat board.size then
   some (nr.toNat*board.size+nc.toNat)
  else none

def insertSquare (xs : List Nat) (n : Nat) : List Nat :=
 if xs.contains n then xs else xs++[n]

set_option genInjectivity false in
structure GroupWalk where
 group : List Nat
 liberties : List Nat := []
 queue : List Nat

theorem GroupWalk.mk.inj {x0 x1 x2 y0 y1 y2} (h : GroupWalk.mk x0 x1 x2 = GroupWalk.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem GroupWalk.mk.inj_iff {x0 x1 x2 y0 y1 y2} : GroupWalk.mk x0 x1 x2 = GroupWalk.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact GroupWalk.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


-- One queued visit per board square; newly encountered stones are recorded
-- before enqueueing, exactly as in the source's visited set.
def groupWalk (board : GoBoard) (color : Nat) : Nat → GroupWalk → GroupWalk
 | 0, g => g
 | n+1, g =>
  match g.queue with
  | [] => g
  | curr::rest =>
   let next := (neighbors board curr).foldl (fun a square =>
    let cell := board.cells.getD square 0
    if cell = 0 then {a with liberties := insertSquare a.liberties square}
    else if cell = color ∧ !(a.group.contains square) then
     {a with group := a.group++[square],queue := a.queue++[square]}
    else a) {g with queue := rest}
   groupWalk board color n next

def getGroup (board : GoBoard) (start : Nat) : List Nat × List Nat :=
 let color := board.cells.getD start 0
 if color = 0 then ([],[])
 else
  let g := groupWalk board color (board.size*board.size) {group := [start],queue := [start]}
  (g.group,g.liberties)

def boardKey (board : GoBoard) : String :=
 SFT.Host.Text.join (board.cells.toList.map fun n => SFT.Applications.FoldChess.integerText (Int.ofNat n))

def capturedIndices (board : GoBoard) (idx color : Nat) : List Nat :=
 let opponent := 3-color
 (neighbors board idx).foldl (fun captured square =>
  if board.cells.getD square 0 = opponent then
   let (group,libs) := getGroup board square
   if libs.isEmpty then captured++group else captured
  else captured) []

def captureAfterPlacement (board : GoBoard) (idx color : Nat) : GoBoard :=
 let captured := capturedIndices board idx color
 let cells := captured.foldl (fun cells square => cells.setIfInBounds square 0) board.cells
 {board with cells}

def isLegal (board : GoBoard) (idx color : Nat) : Bool :=
 if board.cells.getD idx 0 ≠ 0 then false
 else if board.koSquare = some idx then false
 else
  let test := captureAfterPlacement {board with cells := board.cells.setIfInBounds idx color} idx color
  let (_,libs) := getGroup test idx
  if libs.isEmpty then false
  else !(board.history.any fun old => SFT.Host.Text.equal old (boardKey test))

def retainHistory (board : GoBoard) : GoBoard :=
 {board with history := board.history++[boardKey board]}

def playMove (board : GoBoard) (idx : Option Nat) (color : Nat) : Bool × GoBoard :=
 match idx with
 | none => (true,{retainHistory board with koSquare := none})
 | some square =>
  if !(isLegal board square color) then (false,board)
  else
   let placed := {board with cells := board.cells.setIfInBounds square color}
   let removed := capturedIndices placed square color
   let captured := captureAfterPlacement placed square color
   let ko := if removed.length = 1 then removed.head? else none
   (true,retainHistory {captured with koSquare := ko})

def legalMoves (board : GoBoard) (color : Nat) : List Nat :=
 (List.range (board.size*board.size)).filter fun idx => isLegal board idx color
end SFT.Applications.FoldGo
