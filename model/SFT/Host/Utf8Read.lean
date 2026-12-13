import SFT.Host.Text
import SFT.Host.Utf8Append
namespace SFT.Host.Utf8Read

def fromBytes (a : ByteArray) : Option String :=
 let s := String.ofList (Text.decode a.size a.data.toList)
 if (s.toUTF8.data.toList.map UInt8.toNat) == (a.data.toList.map UInt8.toNat) then some s else none

def readFile (path : System.FilePath) : IO String := do
 let data ← IO.FS.readBinFile path
 match fromBytes data with
 | some s => return s
 | none => throw <| IO.Error.userError <|
     Utf8Append.append (Utf8Append.append "Tried to read file '" path.toString) "' containing non UTF-8 data."

end SFT.Host.Utf8Read

namespace SFT.Host.Utf8Read
open SFT.Host.Text (chars)
-- POSIX path operations for the macOS application sources.
def pathJoin (base sub : System.FilePath) : System.FilePath :=
 if (chars sub.toString).head? == some '/' then sub
 else ⟨Text.join [base.toString,"/",sub.toString]⟩

set_option backward.match.sparseCases false in
def parentPath (p : System.FilePath) : Option System.FilePath :=
 let xs := chars p.toString
 if xs == ['/'] then none else
 match xs.reverse.dropWhile (· != '/') with
 | [] => none
 | [_] => some ⟨"/"⟩
 | _::rest => some ⟨String.ofList rest.reverse⟩

def readHandle (h : IO.FS.Handle) : IO String := do
 match fromBytes (← h.readBinToEnd) with
 | some s => return s
 | none => throw (IO.userError "stream contains invalid UTF-8")

def output (args : IO.Process.SpawnArgs) : IO IO.Process.Output := do
 let child ← IO.Process.spawn {args with stdin := .null, stdout := .piped, stderr := .piped}
 let out ← (readHandle child.stdout).asTask Task.Priority.dedicated
 let stderr ← readHandle child.stderr
 let exitCode ← child.wait
 let stdout ← match out.get with
  | .ok s => pure s
  | .error e => throw e
 return {exitCode,stdout,stderr}
end SFT.Host.Utf8Read
