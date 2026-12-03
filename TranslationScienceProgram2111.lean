import SFT.Computation.ConventionalTranslation
open SFT.Computation.ConventionalTranslation SFT.InformationScience.QuantitySupport

def main : IO Unit := do
 let mut total := 0
 for n in List.range 14 do
  let ws := words externalLabels (n+1)
  total := total + ws.length
  IO.println s!"{n+1}\t{ws.length}\t{ws.all transportWord}"
 IO.println s!"total\t{total}\t{transportHolds 14}"
 IO.println s!"seven\t{transportHolds 7}"
 IO.println s!"changed\t{changedEncodingRejects}"
 IO.println s!"zero\t{transportHolds 0}"
 IO.println s!"negative\t{transportHolds (-3)}"
