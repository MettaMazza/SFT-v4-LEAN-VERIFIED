import SFT.Physics.ProtonComparisonMeasurement
open SFT.Physics.ProtonComparisonMeasurement
def main : IO Unit := do
 for (label,v) in [("archived","1836.152673426"),("synthetic overlap","1836.325448813"),("synthetic distant","1900.000000000")] do
   let row := SFT.Host.Canonical.Value.object [("value",.text v),("standard_uncertainty",.text "0.000000032")]
   match protonClassificationRow row with
   | .ok s => IO.println s!"{label} returned {s}"
   | .error e => IO.println s!"{label} rejected {e}"
