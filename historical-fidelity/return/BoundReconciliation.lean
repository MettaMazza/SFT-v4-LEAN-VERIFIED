import Lean.Data.Json
import SFT.Historical.SelectionBinding
import SFT.Physics.GrandLockObservationValidation

open SFT.Physics SFT.Host.Canonical RunningConvergenceMeasurement
open SFT.Foundation.AdmissionControls (admissionIdentity)

def convert : Nat → Lean.Json → Except String Value
 | 0,_ => .error "record nesting exceeds limit"
 | _+1,.null => pure .null
 | _+1,.bool b => pure (.boolean b)
 | _+1,.str s => pure (.text s)
 | _+1,.num n => if n.exponent == 0 then pure (.integer n.mantissa) else throw "noninteger"
 | n+1,.arr a => do pure (.array (← a.toList.mapM (convert n)))
 | n+1,.obj o => do
   let fields ← o.toList.mapM fun (k,v) => do pure (k,← convert n v)
   pure (.object fields)

def decode (bytes : ByteArray) : Except String Value := do
 let some s := String.fromUTF8? bytes | throw "invalid UTF-8"
 convert 64 (← Lean.Json.parse s)

-- Only the bytes passed to the registered hash check can supply the record.
def bound (bytes : ByteArray) (files : List (String × ByteArray))
    (seal host implementation : String) (before after : HostilePackage.Snapshot) :
    Except String GrandLockObservationBaseValidation.Validation := do
 let record ← decode bytes
 let result ← GrandLockObservationValidation.validate bytes files record
   "SFT-PHYS-VALIDATION-GRAND-LOCK-076" seal host implementation before after

 let path ← text (← field record "prelock_input_path")
 let pre ← decode (← PostNewtonianRecords.fileBytes files path)
 let _ ← HistoricalSelection.reconstruct pre record
 return result

-- Exercise the two list checks on identical inputs. No changed list is admitted.
def compareLists (ids selected : List String) : IO Unit := do
 let emit := fun (tag : String) (xs : List String) =>
   IO.println (String.intercalate "\t" ([tag,toString (GrandLockObservationAnalysis.adverseExact xs ids),
     toString (HistoricalSelection.agrees selected xs)] ++ xs))
 emit "original" selected
 emit "reverse" selected.reverse
 for i in List.range selected.length do
   let left := selected.take i
   let right := selected.drop (i+1)
   emit "delete" (left ++ right)
   emit "outside" (left ++ ["OUTSIDE_CENSUS"] ++ right)
   for name in ids do
     let candidate := left ++ [name] ++ right
     if candidate != selected then
       emit (if selected.contains name then "duplicate" else "substitute") candidate
   match right with
   | [] => pure ()
   | y :: ys => emit "transpose" (left ++ [y] ++ (selected.drop i).take 1 ++ ys)

-- These two files are the authority inputs in the isolated review directory.
def capture (folder : System.FilePath) (paths : List String) :
    IO (List (String × ByteArray) × HostilePackage.Snapshot) := do
 let files ← paths.mapM fun p => do pure (p,← IO.FS.readBinFile (folder / p))
 let hashes := files.map fun p => (p.1,"sha256:" ++ SFT.Host.SHA256Chunks.digest p.2)
 let root := folder.toString
 let digest := admissionIdentity (HostilePackage.snapshotPayload root hashes)
 pure (files,⟨root,hashes,digest⟩)

def main (args : List String) : IO Unit := do
 let [dir,input,receipt,seal,host,implementation] := args | throw (IO.userError "expected review inputs")
 let folder := System.FilePath.mk dir
 let bytes ← IO.FS.readBinFile (folder / "original.json")
 let changed ← IO.FS.readBinFile (folder / "reversed.json")
 let (files,before) ← capture folder [input,receipt]
 let (_,after) ← capture folder [input,receipt]
 let original ← IO.ofExcept (bound bytes files seal host implementation before after)
 unless original.passed do throw (IO.userError "original failed")
 IO.println (render original.value)
 match bound changed files seal host implementation before after with
 | .error reason => IO.println reason
 | .ok _ => throw (IO.userError "changed bytes admitted")
 -- Diagnostic only. Supply different decoded data to the old two-input API.
 -- Never use this branch for registration or as a measurement.
 let mixed ← IO.ofExcept (GrandLockObservationValidation.validate bytes files
   (← IO.ofExcept (decode changed)) "SFT-PHYS-VALIDATION-GRAND-LOCK-076"
   seal host implementation before after)
 IO.println (render (.object [("diagnostic_only",.boolean true),("passed",.boolean mixed.passed),
   ("measurement_receipt_hash",← IO.ofExcept (field mixed.value "measurement_receipt_hash"))]))
 let pre ← IO.ofExcept (decode (← IO.ofExcept (PostNewtonianRecords.fileBytes files input)))
 let record ← IO.ofExcept (decode bytes)
 let (ids,selected) ← IO.ofExcept (HistoricalSelection.reconstruct pre record)
 compareLists ids selected
 let (_,last) ← capture folder [input,receipt]
 unless decide (before = last) do throw (IO.userError "review authority files changed")
