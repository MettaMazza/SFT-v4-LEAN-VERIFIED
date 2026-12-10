import Lean.Data.Json
import SFT.Physics.CriticalObservationMeasurement
import SFT.Physics.CriticalMeasuredMeasurement

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement

def decodeInput : Nat → Lean.Json → Except String Value
 | 0, _ => .error "record nesting exceeds limit"
 | _+1, .str s => .ok (.text s)
 | _+1, .bool b => .ok (.boolean b)
 | _+1, .num n => do pure (.integer (← (Lean.Json.num n).getInt?))
 | n+1, .arr xs => do pure (.array (← xs.toList.mapM (decodeInput n)))
 | n+1, .obj fs => do
   let pairs ← fs.toList.mapM fun (k,v) => do pure (k, ← decodeInput n v)
   pure (.object pairs)
 | _+1, .null => .error "unexpected null"

-- The source checker binds these lists to the two empirical conjunctions.
-- Report every failed term, even when an earlier term already failed.
def failures (analysis keys : Value) : Except String Value := do
 let names ← (← array keys).mapM text
 let mut failed : List Value := []
 for name in names do
  unless (← boolField analysis name) do failed := .text name :: failed
 pure (.array failed.reverse)

def compareCase (request row : Value) : Except String Value := do
 let target ← field row "target"
 let prior ← CriticalObservationMeasurement.exactCriticalityAnalysis target
 let nextInput := Value.object [("record",← field request "record"),
    ("original",.object [("registered_target",target)])]
 let later ← CriticalMeasuredMeasurement.exactCriticalityAnalysis nextInput
 let first ← failures prior (← field request "earlier_keys")
 let second ← failures later (← field request "later_keys")
 pure (.object [("case",← field row "case"),("earlier",prior),("later",later),
    ("earlier_failed",first),("later_failed",second)])

def main (args : List String) : IO Unit := do
 let [path] := args | throw (IO.userError "expected paired inputs")
 let doc ← IO.ofExcept (Lean.Json.parse (← IO.FS.readFile path))
 let request ← IO.ofExcept (decodeInput 16 doc)
 let cases ← IO.ofExcept (field request "cases" >>= array)
 for row in cases do
  IO.println (render (← IO.ofExcept (compareCase request row)))
