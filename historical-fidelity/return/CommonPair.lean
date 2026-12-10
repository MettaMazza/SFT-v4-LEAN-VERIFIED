import Lean.Data.Json
import SFT.Physics.CommonScaleAxisValidation
import SFT.Physics.CommonMeasuredValidation

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement

-- Only the measurement layer receives these copies. Custody hashes remain fixed.
def unpackCommon : Nat → Lean.Json → Except String Value
 | 0, _ => .error "input nesting"
 | _+1, .str s => .ok (.text s)
 | _+1, .bool b => .ok (.boolean b)
 | n+1, .arr xs => do pure (.array (← xs.toList.mapM (unpackCommon n)))
 | n+1, .obj fs => do
   let pairs ← fs.toList.mapM fun (k,v) => do pure (k, ← unpackCommon n v)
   pure (.object pairs)
 | _, _ => .error "expected text, Boolean, array or object"

def commonPair (row : Value) : Except String Value := do
 let later ← CommonMeasuredMeasurement.originalRecordTarget (← field row "later")
 let analysis ← CommonMeasuredAnalysis.exactAnalysis later
 let previous ← match CommonScaleAxisMeasurement.exactMeasurementAnalysis (← field row "earlier") with
  | .error message => pure (Value.object [("error",.text message)])
  | .ok a => do
   let keys := CommonScaleAxisValidation.requiredAnalysis
   let ok := keys.all (fun k => CommonScaleAxisMeasurement.isTrue (CommonScaleAxisMeasurement.get a k))
   pure (Value.object [("analysis",a),("required",.boolean ok)])
 pure (.object [("case",← field row "case"),("earlier",previous),
   ("later",CommonMeasuredMeasurement.analysisValue analysis),
   ("later_required",.boolean (CommonMeasuredAnalysis.empirical analysis))])

def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected common-scale cases")
 let doc ← IO.ofExcept (Lean.Json.parse (← IO.FS.readFile path))
 let rows ← IO.ofExcept (unpackCommon 16 doc >>= array)
 let firstRow :: _ := rows | throw (IO.userError "empty cases")
 let old ← IO.ofExcept (field firstRow "earlier")
 let newTarget ← IO.ofExcept (field firstRow "later")
 for row in rows do
  let label ← IO.ofExcept (field row "case" >>= text)
  let earlier ← IO.ofExcept (field row "earlier")
  let later ← IO.ofExcept (field row "later")
  if label == "030 terminal control" then
   let changed ← IO.ofExcept (CommonScaleAxisMeasurement.tamperedTarget old)
   unless sameValue changed earlier do throw (IO.userError label)
  if label == "054 terminal control" then
   let changed ← IO.ofExcept (CommonMeasuredValidation.tamperedTerminal newTarget)
   unless sameValue changed later do throw (IO.userError label)
  if label == "054 APV control" then
   let changed ← IO.ofExcept (CommonMeasuredValidation.tamperedAPV newTarget)
   unless sameValue changed later do throw (IO.userError label)
  IO.println (render (← IO.ofExcept (commonPair row)))
