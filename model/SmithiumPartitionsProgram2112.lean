import SFT.Host.Text
import SFT.Chemistry.SmithiumSynthesisConservation
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Text.append⟩
set_option backward.match.sparseCases false
open SFT.Chemistry.SmithiumSynthesisConservation
def main : IO Unit := do
 for p in positiveEntrancePartitions do
  SFT.Host.EntryIO.println s!"{p.1}\t{p.2.1}\t{p.2.2.1}\t{p.2.2.2}"
