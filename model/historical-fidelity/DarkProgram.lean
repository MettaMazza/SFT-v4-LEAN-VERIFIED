import SFT.Historical.DarkSectors
open HistoricalDark HistoricalSearch HistoricalDerivation SFT.Foundation.ExactOperations

def main : IO Unit := do
 unless (part? 0 1).isNone && (orbit one).isSome && (hadrons 4).isNone &&
        (mixing 1).isNone && (gap 7 5 0).isNone && (gap 5 5 0).isNone do
   throw (IO.userError "sector boundary controls failed")
 for (p,d,v,s) in [(3,(8,9),(5,9),2),(5,(14,15),(9,15),3),(7,(20,21),(13,21),4)] do
   let some expected := part? v.1 v.2 | throw (IO.userError "bad reference")
   unless mixing p == some (d,rank expected) && hadrons p == some (p,2,s) do
     throw (IO.userError "sector comparison failed")
   IO.println s!"p={p} mixing={mixing p} (baryon,meson,charge)={hadrons p}"
 unless running == some 66 && (gap 2 3 0).map rank == some (1,12) &&
        (gap 5 7 0).map rank == some (1,24) do
   throw (IO.userError "running law failed")
 for d in [:11] do
   let gs := sectors.map fun p => (coupling p d).map rank
   let gaps := pairs.map fun (i,j) => (gap i j d).map rank
   IO.println s!"depth={d} couplings={gs} gaps={gaps}"
