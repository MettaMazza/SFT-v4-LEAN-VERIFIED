import SFT.Historical.DemonReturn
open HistoricalDemon SFT.Foundation.ExactOperations SFT.Foundation.ExactPartCarrier

def pair (x : Part) := (x.numerator,x.denominator)
def unwrapTrace : Except String Trace → IO Trace
 | .ok t => pure t
 | .error e => throw (IO.userError e)

def main : IO Unit := do
 let start := normalizePart 1 109 (by decide) (by decide)
 for step in [direct,feedback] do
  for bit in [recorded,upper] do
   let t ← unwrapTrace (run step bit 100 start)
   unless t.states.length == 100 && t.bits.length == 100 &&
     pair (rewind t.bits t.last) == pair start do throw (IO.userError "history")
   for (x,b) in t.states.zip t.bits do
    IO.println s!"{x.numerator} {x.denominator} {b}"
   IO.println s!"end {t.last.numerator} {t.last.denominator}"
 for x in [half,one] do
  let orig ← unwrapTrace (run feedback recorded 100 x)
  let alt ← unwrapTrace (run feedback upper 100 x)
  unless orig.bits == List.replicate 100 true && pair orig.last == pair one &&
    pair (rewind alt.bits alt.last) == pair x do throw (IO.userError "boundary")
