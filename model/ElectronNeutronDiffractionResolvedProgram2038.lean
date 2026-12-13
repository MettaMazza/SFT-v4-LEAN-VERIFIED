import SFT.Host.Utf8Read
import SFT.Chemistry.ElectronNeutronDiffractionValidation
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
set_option maxHeartbeats 100000000
open SFT.Chemistry.NuclideCarrierAnalysis
def main : IO Unit := do
 let raw ← SFT.Host.Utf8Read.readFile "work/electronneutron2038_resolved_input.json"
 let input ← IO.ofExcept (SFT.Host.EntryIO.Json.parse raw)
 let analysis ← IO.ofExcept (field input "analysis_document" >>= decodeDocument (raw.utf8ByteSize+1))
 let viewsRaw ← SFT.Host.Utf8Read.readFile "work/electronneutron2037_source_views.json"
 let views ← IO.ofExcept (SFT.Host.EntryIO.Json.parse viewsRaw)
 let nodes : List ElectronNeutronDiffractionAnalysis.HtmlNode ← IO.ofExcept (do
  (← items views "html_nodes").mapM fun row => do
   return ⟨← text row "tag",← row.getObjValAs? Nat "parent"⟩)
 let inputs : List SurfaceInput ← IO.ofExcept (do
  (← items views "surfaces").mapM fun row => do
   let pages ← (← items row "pages").mapM fun page =>
    if page == SFT.Host.EntryIO.Json.null then pure none else do return some (← page.getStr?)
   return ⟨← text row "path",pages,[]⟩)
 let before ← IO.ofExcept (field input "before" >>= protectedSnapshot)
 let after ← IO.ofExcept (field input "after" >>= protectedSnapshot)
 let derivationSeal ← IO.ofExcept (text input "derivation_seal")
 let host ← IO.ofExcept (text input "host")
 let implementation ← IO.ofExcept (text input "implementation")
 let held ← IO.ofExcept (field input "source_prefix")
 let source : XrayDiffractionAnalysis.SourcePrefix := ⟨← IO.ofExcept (held.getObjValAs? Nat "count"),
  ← IO.ofExcept (held.getObjValAs? Nat "bytes"),← IO.ofExcept (field held "pages" >>= convert 10),
  ← IO.ofExcept (field held "htmls" >>= convert 10),← IO.ofExcept (text held "vector_hash")⟩
 let (summary,checks) ← IO.ofExcept (ElectronNeutronDiffractionAnalysis.resolvedAnalysis source (XrayDiffractionJSON.view analysis) nodes inputs)
 let omission := match ElectronNeutronDiffractionAnalysis.resolvedAnalysis source (XrayDiffractionJSON.view analysis) nodes inputs true with
  | .error _=>true
  | .ok _=>false
 let result ← IO.ofExcept (ElectronNeutronDiffractionValidation.validateResolved summary checks omission derivationSeal host implementation before after)
 let output : CJ := .object [("summary",summary),("checks",.object (checks.map (fun (k,v)=>(k,.boolean v)))),
  ("omission_rejected",.boolean omission),("empirical",result),("program",ElectronNeutronDiffractionExperiment.predictionDocument),
  ("registration",ElectronNeutronDiffractionExperiment.registration)]
 SFT.Host.EntryIO.println (SFT.Host.Canonical.render output)
