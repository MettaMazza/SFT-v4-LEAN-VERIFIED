import Lean.Data.Json
import SFT.Physics.ThermalObservationValidation
import SFT.Physics.ThermalMeasuredInputProofs

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement

def unpackThermal : Nat → Lean.Json → Except String Value
 | 0, _ => .error "input nesting"
 | _+1, .str s => .ok (.text s)
 | _+1, .num n => do pure (.integer (← (Lean.Json.num n).getInt?))
 | _+1, .bool b => .ok (.boolean b)
 | n+1, .arr xs => do pure (.array (← xs.toList.mapM (unpackThermal n)))
 | n+1, .obj fs => do
   let pairs ← fs.toList.mapM fun (k,v) => do pure (k, ← unpackThermal n v)
   pure (.object pairs)
 | _, _ => .error "expected text, Boolean, array or object"

def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected thermal cases")
 let doc ← IO.ofExcept (Lean.Json.parse (← IO.FS.readFile path))
 let rows ← IO.ofExcept (unpackThermal 20 doc >>= array)
 let archived := ThermalMeasuredInputProofs.originalTarget
 for row in rows do
  let label ← IO.ofExcept (field row "case" >>= text)
  let target ← IO.ofExcept (field row "target")
  let original ← IO.ofExcept (field target "original")
  let measured ← IO.ofExcept (field original "registered_target")
  if label == "archived" then
   unless sameValue target archived do throw (IO.userError label)
  if label == "helium control" then
   let changed ← IO.ofExcept (ThermalMeasuredValidation.tamperedHelium archived)
   unless sameValue changed target do throw (IO.userError label)
  if label == "count control" then
   let changed ← IO.ofExcept (ThermalMeasuredValidation.tamperedPeaks archived)
   unless sameValue changed target do throw (IO.userError label)
  let earlier ← IO.ofExcept (ThermalObservationMeasurement.exactThermalAnalysis measured)
  let later ← IO.ofExcept (ThermalMeasuredMeasurement.exactThermalAnalysis target)
  IO.println (render (.object [("case",.text label),("earlier",earlier),("later",later)]))
