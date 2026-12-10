import SFT.Historical.MeasurementReturn
open HistoricalWalsh

def main : IO Unit := do
 for mask in [1:65536] do
  let x := (List.range 16).map (fun j => Int.ofNat ((mask / (2^j)) % 2))
  let (a,b) := sizes 4 x
  unless a*b >= 16 do throw (IO.userError "support bound")
  IO.println s!"{mask} {a} {b}"
