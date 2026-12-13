import SFT.Chemistry.SelectivityDistributionValidation
import Lean
open SFT.Chemistry.SelectivityDistributionObservation
abbrev J := Lean.Json
def items (j : J) (key : String) : Except String (List J) := do
 return (← (← j.getObjVal? key).getArr?).toList
def decode : Nat → J → Except String Value
 | 0,_ => .error "JSON nesting exceeds input byte count"
 | n+1,j => do
  let xs ← j.getArr?
  let tag ← (xs[0]?.getD Lean.Json.null).getStr?
  let value := xs[1]?.getD Lean.Json.null
  match tag with
  | "null" => pure .null
  | "bool" => return .boolean (← value.getBool?)
  | "text" => return .text (← value.getStr?)
  | "number" =>
    let inscription ← value.getStr?
    let some numerator := (← (xs[2]?.getD Lean.Json.null).getStr?).toInt? | throw "invalid numerator"
    let some denominator := (← (xs[3]?.getD Lean.Json.null).getStr?).toNat? | throw "invalid denominator"
    return .number inscription numerator denominator
  | "array" => return .array (← (← value.getArr?).toList.mapM (decode n))
  | "object" =>
    let fields ← (← value.getArr?).toList.mapM fun (p : J) => do
      let pair ← p.getArr?
      return (← (pair[0]?.getD Lean.Json.null).getStr?,← decode n (pair[1]?.getD Lean.Json.null))
    return .object fields
  | _ => throw "invalid observation tag"
def product (fuel : Nat) (j : J) : Except String Product := do
 return ⟨← decode fuel (← j.getObjVal? "record"),← j.getObjValAs? Nat "identifier_count",← j.getObjValAs? Nat "measurement_count"⟩
def outcome (fuel : Nat) (j : J) : Except String Outcome := do
 return ⟨← decode fuel (← j.getObjVal? "record"),← (← items j "products").mapM (product fuel)⟩
def field (j : Lean.Json) (key : String) := j.getObjVal? key
def text (j : Lean.Json) (key : String) := j.getObjValAs? String key
def protectedSnapshot (j : Lean.Json) : Except String SFT.Physics.HostilePackage.Snapshot := do
 let pairs ← (← items j "file_hashes").mapM fun row => do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 return ⟨← text j "root_identity",pairs,← text j "snapshot_hash"⟩


def main : IO Unit := do
 let raw ← IO.FS.readFile "work/selectivity2009_validation_input.json"
 let doc ← IO.ofExcept (Lean.Json.parse raw)
 let rows ← (← IO.ofExcept (items doc "rows")).mapM fun j => do
  let payloadPath ← IO.ofExcept (j.getObjValAs? String "payload_path")
  let payload ← IO.FS.readBinFile payloadPath
  let id ← IO.ofExcept (j.getObjVal? "reaction_id" >>= decode (raw.utf8ByteSize+1))
  let outcomes ← IO.ofExcept ((← IO.ofExcept (items j "outcomes")).mapM (outcome (raw.utf8ByteSize+1)))
  return ({reactionId:=id,payload:=payload,outcomes:=outcomes} : ReactionRow)
 let analysis ← IO.ofExcept (doc.getObjVal? "analysis" >>= decode (raw.utf8ByteSize+1))
 let definitions ← IO.ofExcept (items doc "definitions")
 let chemo ← IO.ofExcept ((definitions[0]?.getD Lean.Json.null).getStr?)
 let regio ← IO.ofExcept ((definitions[1]?.getD Lean.Json.null).getStr?)
 let stereo ← IO.ofExcept ((definitions[2]?.getD Lean.Json.null).getStr?)
 let files ← (← IO.ofExcept (items doc "files")).mapM fun f => do
  let path ← IO.ofExcept (text f "path")
  let bytes ← IO.FS.readBinFile (System.FilePath.mk "work/pinned_selectivity2008" / path)
  return ({path:=path,present:=true,bytes:=bytes.size,hash:=SFT.Host.Text.append "sha256:" (SFT.Host.SHA256.digest bytes)} : SFT.Chemistry.AdditionAnalysis.FileReceipt)
 let input : SFT.Chemistry.SelectivityDistributionValidation.Input := ⟨files,analysis,rows,chemo,regio,stereo,raw.utf8ByteSize+1⟩
 let before ← IO.ofExcept (field doc "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field doc "after" >>= protectedSnapshot)
 let derivation ← IO.ofExcept (text doc "derivation")
 let host ← IO.ofExcept (text doc "host")
 let implementation ← IO.ofExcept (text doc "implementation")
 let result ← IO.ofExcept (SFT.Chemistry.SelectivityDistributionValidation.validate input derivation host implementation before after)
 IO.println (SFT.Host.Canonical.render result.value)
