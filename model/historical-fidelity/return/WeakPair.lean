import Lean.Data.Json
import SFT.Physics.PrecisionValidationRecords
import SFT.Physics.ElectroweakMeasuredMeasurement

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement

-- Input transport only. All measured decimals must remain strings.
def unpack : Nat → Lean.Json → Except String Value
 | 0, _ => .error "record nesting exceeds limit"
 | _+1, .str s => .ok (.text s)
 | _+1, .bool b => .ok (.boolean b)
 | n+1, .arr xs => do pure (.array (← xs.toList.mapM (unpack n)))
 | n+1, .obj fs => do
   let pairs ← fs.toList.mapM fun (k,v) => do pure (k, ← unpack n v)
   pure (.object pairs)
 | _+1, _ => .error "unexpected input type"

def paired (files : List (String × ByteArray)) (row : Value) : Except String Value := do
 let old ← PrecisionValidationRecords.electroweakRecord files (← field row "earlier")
 let t ← ElectroweakMeasuredMeasurement.originalRecordTarget (← field row "later")
 let a ← ElectroweakMeasuredAnalysis.exactAnalysis t
 let cosine ← ElectroweakTerminalRatio.cosSquared
 let allHit := PrecisionValidationOperations.contains a.allInputWZSquaredMethodRecord
   (BoundaryGrowth.asFraction cosine)
 let intervals := [("on_shell_interval",a.directOnShellInterval),
    ("compatible_wz_interval",a.compatibleWZSquaredInterval),
    ("all_input_wz_interval",a.allInputWZSquaredMethodRecord)]
 for (name,bounds) in intervals do
  unless render (← field old name) == render (PrecisionValidationRecords.intervalStrings bounds) do
   throw ("endpoint difference in " ++ name)
 let outcomes ← field old "outcomes"
 for (name,hit) in [("on_shell_weak_share_inside",a.forcedSineInsideDirectInterval),
     ("compatible_input_wz_inside",a.forcedCosineInsideCompatibleWZInterval),
     ("all_input_wz_inside",allHit)] do
  unless (← boolField outcomes name) == hit do throw ("inclusion difference in " ++ name)
 pure (.object [("case",← field row "case"),("earlier",old),
   ("later",ElectroweakMeasuredMeasurement.analysisValue a),
   ("later_empirical",.boolean (ElectroweakMeasuredAnalysis.empirical a))])

def main (args : List String) : IO Unit := do
 let [path,folder] := args | throw (IO.userError "expected cases and snapshot directory")
 let doc ← IO.ofExcept (Lean.Json.parse (← IO.FS.readFile path))
 let cases ← IO.ofExcept (unpack 16 doc >>= array)
 let files ← PrecisionValidationRecords.pdgSourceHashes.mapM fun p => do
  let bytes ← IO.FS.readBinFile (System.FilePath.mk folder / p.1)
  pure (p.1,bytes)
 for row in cases do
  IO.println (render (← IO.ofExcept (paired files row)))
