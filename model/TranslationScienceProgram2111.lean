import SFT.Computation.ConventionalTranslation
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Text.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Computation.ConventionalTranslation SFT.InformationScience.QuantitySupport

def main : IO Unit := do
 let mut total := 0
 for n in List.range 14 do
  let ws := words externalLabels (n+1)
  total := total + ws.length
  SFT.Host.EntryIO.println s!"{n+1}\t{ws.length}\t{ws.all transportWord}"
 SFT.Host.EntryIO.println s!"total\t{total}\t{transportHolds 14}"
 SFT.Host.EntryIO.println s!"seven\t{transportHolds 7}"
 SFT.Host.EntryIO.println s!"changed\t{changedEncodingRejects}"
 SFT.Host.EntryIO.println s!"zero\t{transportHolds 0}"
 SFT.Host.EntryIO.println s!"negative\t{transportHolds (-3)}"
