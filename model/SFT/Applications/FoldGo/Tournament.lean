import SFT.Applications.FoldGo.Protocol
namespace SFT.Applications.FoldGo
open SFT.Host.Text

def trim (s : String) : String := String.ofList (((chars s).dropWhile whitespace).reverse.dropWhile whitespace).reverse

def printLine (s : String) : IO Unit := do
 (← IO.getStdout).putStr (append s "\n")

def clientConfig : IO.Process.StdioConfig := {stdin := .piped,stdout := .piped,stderr := .null}
set_option genInjectivity false in
structure Client where
 process : Option (IO.Process.Child clientConfig) := none
 board : GoBoard := emptyBoard 9

theorem Client.mk.inj {x0 x1 y0 y1} (h : Client.mk x0 x1 = Client.mk y0 y1) : x0 = y0 ∧ x1 = y1 := by
  cases h
  exact ⟨rfl, rfl⟩

theorem Client.mk.inj_iff {x0 x1 y0 y1} : Client.mk x0 x1 = Client.mk y0 y1 ↔ x0 = y0 ∧ x1 = y1 := by
  constructor
  · exact Client.mk.inj
  · rintro ⟨h0, h1⟩
    cases h0
    cases h1
    rfl


def openClient (command : List String) : IO Client :=
 match command with
 | [] => pure {}
 | cmd::args => do
  let process ← IO.Process.spawn {cmd,args := args.toArray,stdin := .piped,stdout := .piped,stderr := .null}
  return {process := some process}

partial def readResponse (handle : IO.FS.Handle) (lines : List String := []) : IO (List String) := do
 let line ← handle.getLine
 let stripped := trim line
 if equal stripped "" then return lines
 readResponse handle (lines++[stripped])

def clientSend (client : Client) (text : String) : IO (String × Client) := do
 match client.process with
 | some process =>
  printLine (append ">>> SEND: " text)
  try
   process.stdin.putStr (append text "\n")
   process.stdin.flush
  catch error =>
   printLine "!!! BROKEN PIPE."
   throw error
  let lines ← readResponse process.stdout
  let shown := append "[" (append (intercalate ", " (lines.map fun s => append "'" (append s "'"))) "]")
  printLine (append "<<< RECV: " shown)
  return (intercalate "\n" lines,client)
 | none =>
  let parts := words text
  if contains text "boardsize" then
   let size := (decimal (parts.toArray.getD 1 "")).getD 9
   return ("= ",{client with board := emptyBoard size})
  else if contains text "clear_board" then return ("= ",{client with board := emptyBoard client.board.size})
  else if contains text "play" then
   let color := if equal (upper (parts.toArray.getD 1 "")) "B" then 1 else 2
   match gtpToIndex (parts.toArray.getD 2 "") client.board.size with
   | .error error => throw (IO.userError error)
   | .ok move => return ("= ",{client with board := (playMove client.board move color).2})
  else if contains text "genmove" then
   let color := if equal (upper (parts.toArray.getD 1 "")) "B" then 1 else 2
   let move := (legalMoves client.board color).head?
   let board := (playMove client.board move color).2
   return (append "= " (indexToGtp move board.size),{client with board})
  else return ("= ",client)

partial def awaitClose (process : IO.Process.Child clientConfig) (deadline : Nat) : IO Unit := do
 if (← process.tryWait).isSome then return ()
 if (← IO.monoMsNow) ≥ deadline then process.kill; return ()
 IO.sleep 1
 awaitClose process deadline

def closeClient (client : Client) : IO Unit := do
 match client.process with
 | none => pure ()
 | some process =>
  try
   let _ ← clientSend client "quit"
   awaitClose process ((← IO.monoMsNow)+2000)
  catch _ => process.kill

set_option genInjectivity false in
structure RoundState where
 board : GoBoard
 search : SearchContext := {}
 passes : Nat := 0
 movesPlayed : Nat := 0

theorem RoundState.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : RoundState.mk x0 x1 x2 x3 = RoundState.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem RoundState.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : RoundState.mk x0 x1 x2 x3 = RoundState.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact RoundState.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl


def roundSteps (sftColor : Nat) (depth : Int) : Nat → RoundState → Client → IO (RoundState × Client)
 | 0, state, client => pure (state,client)
 | fuel+1, state, client => do
  if state.passes ≥ 2 then return (state,client)
  let current := if state.movesPlayed%2 = 0 then 1 else 2
  let (move,board,search,client) ← if current = sftColor then do
    let (move,search) := selectMoveWithContext state.board sftColor depth state.search
    let board := (playMove state.board move sftColor).2
    let (_,client) ← clientSend client (join ["play ",(if sftColor = 1 then "B" else "W")," ",indexToGtp move board.size])
    pure (move,board,search,client)
   else do
    let opponent := 3-sftColor
    let (reply,client) ← clientSend client (append "genmove " (if opponent = 1 then "B" else "W"))
    let token := (words reply).toArray.getD 1 "pass"
    match gtpToIndex token state.board.size with
    | .error e => throw (IO.userError e)
    | .ok move => pure (move,(playMove state.board move opponent).2,state.search,client)
  let next : RoundState := {board,search,passes := if move.isNone then state.passes+1 else 0,movesPlayed := state.movesPlayed+1}
  roundSteps sftColor depth fuel next client

set_option genInjectivity false in
structure RoundResult where
 round : Nat
 sftColor : Nat
 black : Nat
 white : Nat
 sftWon : Bool
 movesPlayed : Nat

theorem RoundResult.mk.inj {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} (h : RoundResult.mk x0 x1 x2 x3 x4 x5 = RoundResult.mk y0 y1 y2 y3 y4 y5) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem RoundResult.mk.inj_iff {x0 x1 x2 x3 x4 x5 y0 y1 y2 y3 y4 y5} : RoundResult.mk x0 x1 x2 x3 x4 x5 = RoundResult.mk y0 y1 y2 y3 y4 y5 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 := by
  constructor
  · exact RoundResult.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    rfl


def runRound (opponent : List String) (size round : Nat) (depth : Int) (search : SearchContext) : IO (RoundResult × SearchContext) := do
 let sftColor := if round%2 = 0 then 1 else 2
 let client ← openClient opponent
 let (_,client) ← clientSend client (append "boardsize " (SFT.Applications.FoldChess.integerText (Int.ofNat size)))
 let (_,client) ← clientSend client "clear_board"
 let (state,client) ← roundSteps sftColor depth 128 {board := emptyBoard size,search} client
 closeClient client
 let (black,white) := areaScore state.board
 let white := white+7
 let winner := if black > white then 1 else 2
 return ({round := round+1,sftColor,black,white,sftWon := decide (winner = sftColor),movesPlayed := state.movesPlayed},state.search)
end SFT.Applications.FoldGo
