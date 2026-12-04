import SFT.Chemistry.SmithiumFamilyValidation
import Lean
open SFT.Physics
open SFT.Chemistry.SmithiumFamilyValidation
abbrev CJ := SFT.Host.Canonical.Value
def convert : Nat → Lean.Json → Except String CJ
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => match j with
  | .null => .ok .null
  | .bool b => .ok (.boolean b)
  | .num _ => do return .integer (← j.getInt?)
  | .str s => .ok (.text s)
  | .arr xs => do return .array (← xs.toList.mapM (convert n))
  | .obj fs => do return .object (← fs.toList.mapM fun (k,v) => do return (k,← convert n v))
def field (j : Lean.Json) (name : String) := j.getObjVal? name
def text (j : Lean.Json) (name : String) := j.getObjValAs? String name
def items (j : Lean.Json) (name : String) : Except String (List Lean.Json) := do
 return (← (← field j name).getArr?).toList
def snapshotInput (j : Lean.Json) : Except String HostilePackage.Snapshot := do
 let root ← text j "root_identity"
 let digest ← text j "snapshot_hash"
 let rows ← items j "file_hashes"
 let hashes ← rows.mapM fun row=>do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 pure ⟨root,hashes,digest⟩

def main : IO Unit := do
 let raw ← IO.FS.readFile "work/smithium2120_empirical_cases.json"
 let cases ← IO.ofExcept (Lean.Json.parse raw >>= Lean.Json.getArr?)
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
  let registry ← IO.ofExcept (Lean.Json.parse registryRaw >>= convert (registryRaw.utf8ByteSize+1))
  let derivation ← IO.ofExcept (text row "seal")
  let host ← IO.ofExcept (text row "host")
  let implementation ← IO.ofExcept (text row "implementation")
  let before ← IO.ofExcept (field row "before" >>= snapshotInput)
  let after ← IO.ofExcept (field row "after" >>= snapshotInput)
  let outcome := match validate files registry registryRaw.toUTF8 derivation host implementation before after with
   | .error e => SFT.Host.Canonical.Value.text e
   | .ok result => result.value
  results := results++[.object [("name",.text name),("result",outcome)]]
 IO.println (SFT.Host.Canonical.render (.array results))
