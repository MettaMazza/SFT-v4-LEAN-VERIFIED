import SFT.Host.Utf8Read
import SFT.Chemistry.SmithiumFamilyValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
local instance : Append String := ⟨SFT.Host.Utf8Append.append⟩
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Physics
open SFT.Chemistry.SmithiumFamilyValidation
abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → SFT.Host.EntryIO.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.mapM (convert n))
  | .obj fs => do return .object (← fs.mapM fun (k,v) => do return (k,← convert n v))
def field (j : SFT.Host.EntryIO.Json) (name : String) := j.getObjVal? name
def text (j : SFT.Host.EntryIO.Json) (name : String) := j.getObjValAs? String name
def items (j : SFT.Host.EntryIO.Json) (name : String) : Except String (List SFT.Host.EntryIO.Json) := do
 return (← (← field j name).getArr?).toList
def snapshotInput (j : SFT.Host.EntryIO.Json) : Except String HostilePackage.Snapshot := do
 let root ← text j "root_identity"
 let digest ← text j "snapshot_hash"
 let rows ← items j "file_hashes"
 let hashes ← rows.mapM fun row=>do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 pure ⟨root,hashes,digest⟩

def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/smithium2120_empirical_cases.json"
 let cases ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw >>= SFT.Host.EntryIO.Json.getArr?)
 let root := "work/pinned1312/"
 let base := "evidence/external/chemistry/smithium_2026-07-28/"
 let files ← ["iupac_superheavy_discovery_2018.txt","iupac_periodic_table.html","nist_atomic_spectroscopy.html"].mapM fun name => do
  let path := base++name
  let bytes ← IO.FS.readBinFile (root++path)
  pure (⟨path,bytes⟩ : SFT.Chemistry.SmithiumSourceTarget.Snapshot)
 let mut results : List CJ := []
 for row in cases.toList do
  let name ← IO.ofExcept (text row "name")
  let registryRaw ← IO.ofExcept (text row "registry_raw")
  let registry ← IO.ofExcept (SFT.Host.EntryIO.Json.parse registryRaw >>= convert (registryRaw.utf8ByteSize+1))
  let derivation ← IO.ofExcept (text row "seal")
  let host ← IO.ofExcept (text row "host")
  let implementation ← IO.ofExcept (text row "implementation")
  let before ← IO.ofExcept (field row "before" >>= snapshotInput)
  let after ← IO.ofExcept (field row "after" >>= snapshotInput)
  let outcome := match validate files registry registryRaw.toUTF8 derivation host implementation before after with
   | .error e => SFT.Host.Canonical.Value.text e
   | .ok result => result.value
  results := results++[.object [("name",.text name),("result",outcome)]]
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render (.array results))
