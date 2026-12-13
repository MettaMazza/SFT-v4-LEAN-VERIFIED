import SFT.Host.Utf8Read
import SFT.Chemistry.ChemicalAlgorithmCorrespondenceValidation
import Lean
import SFT.Host.EntryIO
import SFT.Host.ListIteration
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
open SFT.Chemistry SFT.Physics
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
def protectedSnapshot (j : SFT.Host.EntryIO.Json) : Except String HostilePackage.Snapshot := do
 let pairs ← (← items j "file_hashes").mapM fun row => do
  let a ← row.getArr?
  return (← a[0]!.getStr?,← a[1]!.getStr?)
 return ⟨← text j "root_identity",pairs,← text j "snapshot_hash"⟩

def decodeDocument : Nat → SFT.Host.EntryIO.Json → Except String XrayDiffractionJSON.Document
 | 0,_ => .error "document nesting exceeds input byte count"
 | n+1,j => do
  let a ← j.getArr?
  let tag ← a[0]!.getStr?
  if tag=="null" then return .scalar .null
  else if tag=="text" then return .scalar (.text (← a[1]!.getStr?))
  else if tag=="integer" then return .scalar (.integer (← a[1]!.getInt?))
  else if tag=="boolean" then return .scalar (.boolean (← a[1]!.getBool?))
  else if tag=="decimal" then return .decimal (← a[1]!.getStr?)
  else if tag=="array" then
   let xs ← a[1]!.getArr?
   return .array (← xs.toList.mapM (decodeDocument n))
  else if tag=="object" then
   let fs ← a[1]!.getArr?
   return .object (← fs.toList.mapM fun field => do
    let pair ← field.getArr?
    return (← pair[0]!.getStr?,← decodeDocument n pair[1]!))
  else throw "unknown external document node"

set_option maxRecDepth 100000
open SFT.Host.Canonical
 def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/algorithm2074_custody_input.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let summary ← IO.ofExcept (field input "summary" >>= convert raw.utf8ByteSize)
 let checksRaw ← IO.ofExcept (field input "checks" >>= SFT.Host.EntryIO.Json.getObj?)
 let checks ← IO.ofExcept (checksRaw.mapM fun (k,v)=>do return (k,← v.getBool?))
 -- JSON host map order is not the source order; restore the literal source targets.
 let checks ← IO.ofExcept (ChemicalAlgorithmCorrespondenceExperiment.targetIds.mapM fun key=>
  match checks.find? (fun row=>SFT.Host.Text.equal row.1 key) with
  | some row=>pure row | none=>Except.error "missing source target")
 let before ← IO.ofExcept (field input "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field input "after" >>= protectedSnapshot)
 let derivationSeal ← IO.ofExcept (text input "derivation_seal")
 let host ← IO.ofExcept (text input "host")
 let impl ← IO.ofExcept (text input "implementation")
 let result ← IO.ofExcept (ChemicalAlgorithmCorrespondenceValidation.validateResolved summary checks true derivationSeal host impl before after)
 let exception := match ChemicalAlgorithmCorrespondenceValidation.vaultBinding with | .error s=>s | .ok _=>"unexpected success"
 SFT.Host.EntryIO.println (render (.object [("downstream",result),("program",ChemicalAlgorithmCorrespondenceExperiment.predictionDocument),("registration",ChemicalAlgorithmCorrespondenceExperiment.registration),("original_exception",.text exception)]))
