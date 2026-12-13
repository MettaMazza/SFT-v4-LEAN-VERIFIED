import SFT
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false

def main : IO Unit := do
  for (key, value) in SFT.Foundation.Root.closureRecord do
    SFT.Host.EntryIO.println ("closure\t" ++ key ++ "\t" ++ value)
  for record in [SFT.Foundation.Root.falsePremiseControl,
      SFT.Foundation.Root.tamperedArtifactControl,
      SFT.Foundation.Root.boundaryControl] do
    SFT.Host.EntryIO.println ("control\t" ++ record.kind ++ "\t" ++ record.premise ++ "\t" ++ record.expected ++ "\t" ++ record.observed ++ "\t" ++ (if record.passed then "true" else "false"))
