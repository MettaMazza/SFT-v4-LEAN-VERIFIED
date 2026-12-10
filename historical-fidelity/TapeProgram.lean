import SFT.Historical.Tape
open HistoricalTape

def main : IO Unit := do
 let table := (List.range 7).map fun i => counts (i+1)
 unless table == [(1,1),(3,2),(7,6),(15,12),(31,30),(63,54),(127,126)] do
   throw (IO.userError "least-period census differs")
 IO.println s!"(fixed after n, least period n) for n=1..7: {table}"
