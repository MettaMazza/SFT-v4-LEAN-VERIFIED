import SFT.Chemistry.SmithiumSynthesisConservation
open SFT.Chemistry.SmithiumSynthesisConservation
def main : IO Unit := do
 for p in positiveEntrancePartitions do
  IO.println s!"{p.1}\t{p.2.1}\t{p.2.2.1}\t{p.2.2.2}"
