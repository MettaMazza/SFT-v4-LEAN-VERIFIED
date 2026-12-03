import SFT.Chemistry.SelectivityDistributionAnalysis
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
def main : IO Unit := do
 let raw ← IO.FS.readFile "work/selectivity2009_observations.json"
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
 let reconstructed := reconstructRows rows
 let result := SFT.Chemistry.SelectivityDistributionAnalysis.exactAnalysis (raw.utf8ByteSize+1) analysis reconstructed chemo regio stereo
 let output := match result with
  | .error e => Value.object [("error",.text e)]
  | .ok (summary,checks) => .object [("summary",summary),("checks",.array (checks.map (fun (key,passed) => .array [.text key,.boolean passed])))]
 let omission := SFT.Chemistry.SelectivityDistributionAnalysis.exactAnalysis (raw.utf8ByteSize+1) analysis reconstructed chemo regio stereo (some (reconstructed.take (reconstructed.length-1)))
 IO.println (render (.object [("original",output),("omission",match omission with | .error e => .text e | .ok _ => .text "incorrectly accepted")]))
