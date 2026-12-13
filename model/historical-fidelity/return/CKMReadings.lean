import SFT.Physics.HistoricalCKM
open SFT.Physics HistoricalCKM QuarkComparison

def boundsText (v : Interval) := s!"{v.1.num}/{v.1.den} {v.2.num}/{v.2.den}"

def main : IO Unit := do
 for fine in [false,true] do
  for extra in [false,true] do
   let predictions ← IO.ofExcept (predict fine extra)
   for width in [1,2,3] do
    let outcomes ← IO.ofExcept (compareRows fine extra width)
    for ((src,p),hit) in (data.zip predictions).zip outcomes do
     let t ← IO.ofExcept (target width src)
     IO.println s!"{fine} {extra} {width} {src.1} {boundsText p} {boundsText t} {hit}"
