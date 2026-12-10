import SFT.Historical.LoopComparison
import SFT.Physics.HistoricalRadiative
import SFT.Physics.FiniteLoopValidationValidation
import Lean.Data.Json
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
def capture (folder : System.FilePath) (paths : List String) :
    IO (List (String × ByteArray) × HostilePackage.Snapshot) := do
 let files ← paths.mapM fun p => do pure (p,← IO.FS.readBinFile (folder / p))
 let hashes := files.map fun p => (p.1,"sha256:" ++ SFT.Host.SHA256Chunks.digest p.2)
 let root := folder.toString
 let digest := admissionIdentity (HostilePackage.snapshotPayload root hashes)
 pure (files,⟨root,hashes,digest⟩)

def ratText (q : Rat) := toString q.num ++ "/" ++ toString q.den
def pairText (q : HistoricalLoop.Q) := toString q.1 ++ "/" ++ toString q.2
def statusText : Except String String → String
 | .ok s => "ok " ++ s
 | .error s => "error " ++ s

def main (args : List String) : IO Unit := do
 let dir :: seal :: host :: impl :: cases := args | throw (IO.userError "missing inputs")
 let folder := System.FilePath.mk dir
 for n in [1,2,6,20,21,64] do
   let q ← IO.ofExcept (FiniteLoop.finiteLoopSum (.integer (.ofNat n)))
   IO.println (String.intercalate " " [toString n,pairText (HistoricalLoop.squares n),
     pairText (HistoricalLoop.dyadic n),ratText q])
 for x in [.boolean false,.boolean true,.integer 0,.integer (-1)] do
   IO.println (statusText ((FiniteLoop.finiteLoopSum x).map ratText))
 for (g,m) in [(11663779,34522),(11663785,34522),(11663791,34522),(11663785,17261),(11663785,69044)] do
   let (lo,hi) ← IO.ofExcept (HistoricalRadiative.band g m)
   IO.println (ratText lo ++ " " ++ ratText hi)
 let bytes ← IO.FS.readBinFile (folder / "original.json")
 let paths := FieldAuthoritativeRecords.componentHashes.map Prod.fst
 let (files,before) ← capture folder paths
 let (_,after) ← capture folder paths
 let original ← IO.ofExcept (decode bytes)
 let outer := fun b fs p => FiniteLoopValidationValidation.validateExternal b fs p seal host impl before after
 let result ← IO.ofExcept (outer bytes files original)
 IO.println (render result.value)
 for name in cases do
   let changed ← IO.FS.readBinFile (folder / name)
   let payload ← IO.ofExcept (decode changed)
   -- Matched bytes and decoded payload, then deliberately mismatched inputs.
   IO.println (statusText ((outer changed files payload).map (fun v => toString v.passed)))
   IO.println (statusText (FieldAuthoritativeRecords.loopClassification bytes files payload))
   IO.println (statusText ((outer bytes files payload).map (fun v => toString v.passed)))
 let pdf := "pdg-2025-electroweak-model.pdf"
 let missing := files.filter (fun p => p.1 != pdf)
 for fs in [missing,(pdf,ByteArray.empty)::missing] do
   IO.println (statusText ((outer bytes fs original).map (fun v => toString v.passed)))
