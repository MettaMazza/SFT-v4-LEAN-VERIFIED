import Lean.Data.Json
import SFT.Physics.HistoricalCosmicRun
import SFT.Physics.CosmicMeasuredInputProofs

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement

def unpackCosmic : Nat → Lean.Json → Except String Value
 | 0, _ => .error "input nesting"
 | _+1, .str s => .ok (.text s)
 | _+1, .bool b => .ok (.boolean b)
 | n+1, .arr xs => do pure (.array (← xs.toList.mapM (unpackCosmic n)))
 | n+1, .obj fs => do
   let pairs ← fs.toList.mapM fun (k,v) => do pure (k, ← unpackCosmic n v)
   pure (.object pairs)
 | _, _ => .error "expected text, Boolean, array or object"

def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected cosmic cases")
 let doc ← IO.ofExcept (Lean.Json.parse (← IO.FS.readFile path))
 let rows ← IO.ofExcept (unpackCosmic 20 doc >>= array)
 for row in rows do
  let label ← IO.ofExcept (field row "case" >>= text)
  let target ← IO.ofExcept (field row "target")
  let original ← IO.ofExcept (field target "original")
  let archived := CosmicMeasuredInputProofs.originalTarget
  if label == "archived" then
   unless sameValue target archived do throw (IO.userError label)
  if label == "H control" then
   let changed ← IO.ofExcept (CosmicMeasuredValidation.tamperedH archived)
   unless sameValue changed target do throw (IO.userError label)
  if label == "transition control" then
   let changed ← IO.ofExcept (CosmicMeasuredValidation.tamperedTransition archived)
   unless sameValue changed target do throw (IO.userError label)
  let earlier ← IO.ofExcept (CosmicComponentTransportMeasurement.measurementRecord original)
  let accepted ← IO.ofExcept (CosmicComponentTransportMeasurement.completeExternalVector earlier)
  let initial ← IO.ofExcept (CosmicMeasuredMeasurement.residualWithin 4 original)
  let (fuel,later) ← HistoricalCosmicRun.analyse target
  if initial.isSome then
   let fixed ← IO.ofExcept (CosmicMeasuredMeasurement.exactCosmicAnalysis target)
   unless sameValue fixed later do throw (IO.userError "four-attempt result changed")
  IO.println (render (.object [("case",.text label),("earlier",earlier),
    ("earlier_required",.boolean accepted),("later",later),
    ("initial_decided",.boolean initial.isSome),("fuel",.integer (.ofNat fuel))]))
