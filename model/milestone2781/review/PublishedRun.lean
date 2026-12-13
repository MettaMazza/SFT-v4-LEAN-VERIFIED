import SFT.MathematicsTranslation.PublishedReconstruction
import Lean.Data.Json
open SFT.Chemistry SFT.Host.Canonical ValidationVectorV2Source HandoffSource
open SFT.MathematicsTranslation
namespace PublishedSourceCheck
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
def load (p : System.FilePath) : IO Value := do IO.ofExcept (decode (← IO.FS.readBinFile p))
end PublishedSourceCheck
open PublishedSourceCheck
def main (args : List String) : IO Unit := do
  let [directory, config] := args | throw (IO.userError "expected pinned directory and run configuration")
  let folder : System.FilePath := directory
  let cfg ← load config
  let paths ← IO.ofExcept (field cfg "paths" >>= strings)
  let authority ← IO.ofExcept (field cfg "admitted_dependencies" >>= strings)
  let posText ← IO.ofExcept (str cfg "position")
  let some pos := posText.toNat? | throw (IO.userError "invalid position")
  let files : List File ← paths.mapM fun (p : String) => do pure ⟨p,← IO.FS.readBinFile (folder / p)⟩
  let v ← IO.ofExcept (PublishedReconstruction.execute pos decode files authority)
  let response ← IO.ofExcept (field v "independent")
  let passed ← IO.ofExcept (field response "passed")
  if !sameValue passed (.boolean true) then throw (IO.userError "independent reconstruction failed")
  IO.println (render (.object [("published_manifest",.text (CanonicalExecutionChunks.identity (← IO.ofExcept (field v "manifest")))),("certificate_hash",← IO.ofExcept (field v "certificate_hash")),("independent_passed",passed)]))
