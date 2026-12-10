import SFT.Historical.MeasurementReturn
open SFT.Foundation.ExactPartCarrier SFT.Foundation.ExactOperations
open SFT.QuantumComputation.ReversibleModel SFT.QuantumComputation.ReversibleObservation
open HistoricalCollapse HistoricalMeasurement
local notation "R(" a "," b ")" => normalizePart a b (by decide) (by decide)

def showPart (x : Part) := s!"{x.numerator}/{x.denominator}"
def chars (bs : List Bool) := String.join (bs.map (fun b => if b then "1" else "0"))
def showWord (w : Word) := chars (HistoricalMeasurement.decode w)
def wordsOf (s : State) := String.intercalate "," (s.branches.map (fun r => showWord r.1))
private def getResult {α : Type} : Except String α → IO α
 | .ok x => pure x
 | .error e => throw (IO.userError e)
private def reject {α : Type} : Except String α → IO Unit
 | .error _ => pure ()
 | .ok _ => throw (IO.userError "invalid case admitted")

def verifyStep (x : Part) : IO Unit := do
 let some y := HistoricalDerivation.verify 1500000 (.fold (.hypothesis x))
   | throw (IO.userError "unverified hypothesis")
 unless showPart y == showPart (foldPart x) do throw (IO.userError "verified fold")

def history (x : Part) (n : Nat) : IO Unit := do
 verifyStep x
 let y := HistoricalFidelity.walk n x
 let bs := bits n x
 unless showPart (rewind bs y) == showPart x do throw (IO.userError "rewind")
 IO.println s!"history {showPart x} {chars bs} {showPart y}"

def compareClasses (n : Nat) : IO Unit := do
 let positions := (List.range n).map toString
 let s ← getResult (completeSupport alphabet positions ["p","q"])
 for (w,p) in s.branches do
  let x := predecessor R(3,4) w
  unless p == "p" && encode (bits n x) == w &&
   showPart (HistoricalFidelity.walk n x) == "3/4" do throw (IO.userError "branch")
  IO.println s!"branch {showWord w} {showPart x}"
 for mode in [0,1,2] do
  let label := fun w : Word =>
   if mode == 0 then showWord w else if mode == 1 then showWord (w.take 1) else "all"
  let mapping := s.branches.map (fun r => (r.1,label r.1))
  reject (observe s mapping "absent")
  let some first := mapping.head? | throw (IO.userError "empty support")
  reject (observe s (mapping.drop 1) first.2)
  reject (observe s (first::mapping) first.2)
  for l in (mapping.map Prod.snd).eraseDups do
   let (chosen,log) ← getResult (observe s mapping l)
   unless chosen.phaseCycle == s.phaseCycle && log.map Prod.fst == s.branches &&
    log.map (fun r => (r.1.1,r.2)) == mapping &&
    chosen.branches == s.branches.filter (fun r => label r.1 == l) do
    throw (IO.userError "selection or retained record")
   IO.println s!"chosen {n} {mode} {l} {wordsOf chosen} {log.length}"

def main : IO Unit := do
 for x in [R(3,8),R(1,3),R(1,2),R(7,8),R(1,5),R(1,1),R(2,3),R(5,16)] do
  verifyStep x
  for _ in [:3] do IO.println s!"fold {showPart x} {showPart (foldPart x)}"
 for n in [1:4] do
  for x in tree n R(3,4) do
   verifyStep x
   IO.println s!"tree {n} {showPart x} {showPart (foldPart x)}"
 for x in [R(3,8),R(7,8),R(1,4),R(3,4),R(1,2),R(1,1),R(1,3),R(2,3),R(1,5),R(4,5)] do
  history x 1
 history R(3,8) 5
 history R(7,16) 4
 history R(1,7) 6
 for n in [1:9] do
  let width := 2^n
  for j in [1:width+1] do
   if hp : 0<j then
    if hq : j≤width then
     let x := normalizePart j width hp hq
     let (inc,y) := inclusive n x
     let strict := bits n x
     unless showPart y == "1/1" && showPart (rewind strict y) == showPart x do
      throw (IO.userError "dyadic endpoint")
     IO.println s!"dyadic {n} {j} {chars strict} {chars inc}"
 reject (completeSupport alphabet [] ["p","q"])
 reject (completeSupport alphabet ["a","a"] ["p","q"])
 for n in [1:7] do compareClasses n
