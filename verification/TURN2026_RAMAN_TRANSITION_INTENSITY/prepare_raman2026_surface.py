from pathlib import Path
import ast,json
w=Path('work');r=w/'turn1064_recovery/SFT/Chemistry';tree=ast.parse((w/'pinned_raman2025/sft/chemistry/photoluminescence_family_batch_v1.py').read_text());ns={}
for node in tree.body:
 if isinstance(node,ast.Assign)and isinstance(node.targets[0],ast.Name)and node.targets[0].id in ['ANALYSIS_PATH','ANALYSIS_HASH','AUTHORITIES']:exec(compile(ast.Module([node],type_ignores=[]),'source','exec'),ns)
q=lambda x:json.dumps(x,ensure_ascii=False)
s='''import SFT.Chemistry.NMRSourceSurface
namespace SFT.Chemistry.PhotoluminescenceSource
open SFT.Host NuclideCarrierAnalysis
abbrev V := Canonical.Value
abbrev digest := NMRSourceSurface.digest
abbrev canonicalDigest := NMRSourceSurface.canonicalDigest
-- The original PDF/XML/workbook host parsers supply these extracted views.
-- Raw source bytes and authority identities are checked independently below.
structure Extracted where
 path : String
 pdfPages : Nat
 xmlParsed : Bool
 workbookOpened : Bool
structure Extent where
 pdfPages : Nat
 htmlDocuments : Nat
 xmlDocuments : Nat
 workbooks : Nat
 sourceBytes : Nat

def countsValue (x : Extent) : V := .object [
 ("pdf_pages",.integer (.ofNat x.pdfPages)),("html_documents",.integer (.ofNat x.htmlDocuments)),
 ("xml_documents",.integer (.ofNat x.xmlDocuments)),("workbooks",.integer (.ofNat x.workbooks))]
def authorities : List (String × String) := AUTHS

def independentSourceExtent (inventory analysis : V) (files : List Snapshot) (extracted : List Extracted) : Except String Extent := do
 let fs ← fields inventory
 let recorded ← field inventory "inventory_payload_sha256" >>= text
 let payload : V := .object (fs.filter (fun (k,_)=> !Text.equal k "inventory_payload_sha256"))
 let sources ← field inventory "sources" >>= array
 if !Text.equal (canonicalDigest payload) recorded || sources.length != 16 then throw "photoluminescence source inventory changed"
 let result ← sources.foldlM (fun (totals : Extent) source=>do
  let path ← field source "path" >>= text
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  let expectedBytes ← field source "byte_count" >>= nat
  let expectedHash ← field source "sha256" >>= text
  if bytes.size != expectedBytes || !Text.equal (digest bytes) expectedHash then throw (Text.append "captured source changed: " path)
  let totals := {totals with sourceBytes:=totals.sourceBytes+bytes.size}
  let kind ← field source "media_kind" >>= text
  if Text.equal kind "html" then return {totals with htmlDocuments:=totals.htmlDocuments+1}
  if !(Text.equal kind "pdf" || Text.equal kind "bioc-xml" || Text.equal kind "pmc-oa-package-unavailable" || Text.equal kind "linked-certified-workbook") then throw "unregistered photoluminescence source kind"
  let input ← match extracted.find? (fun x=>Text.equal x.path path) with
   | none=>.error (Text.append "source extraction absent: " path)
   | some value=>.ok value
  if Text.equal kind "pdf" then return {totals with pdfPages:=totals.pdfPages+input.pdfPages}
  if Text.equal kind "bioc-xml" || Text.equal kind "pmc-oa-package-unavailable" then
   if !input.xmlParsed then throw "XML source parse failed"
   return {totals with xmlDocuments:=totals.xmlDocuments+1}
  if !input.workbookOpened then throw "certified workbook open failed"
  return {totals with workbooks:=totals.workbooks+1}) ⟨0,0,0,0,0⟩
 let expected ← field analysis "complete_source_surface_counts"
 let _ ← field expected "characters"
 let comparable ← fields expected
 if !equal (countsValue result) (.object (comparable.filter (fun (k,_)=> !Text.equal k "characters"))) then throw "complete photoluminescence source extent changed"
 if result.sourceBytes != 3184576 then throw "complete photoluminescence source byte extent changed"
 pure result

def sourcePrefix (analysis inventory : V) (files : List Snapshot) (extracted : List Extracted) : Except String (String × Extent) := do
 let _ ← authorities.mapM fun (path,expected)=>do
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  if !Text.equal (digest bytes) expected then throw (Text.append "ANAL-009--011 authority changed: " path)
 let recorded ← field analysis "complete_result_vector_sha256" >>= text
 let fs ← fields analysis
 let payload : V := .object (fs.filter (fun (k,_)=> !Text.equal k "complete_result_vector_sha256"))
 if !Text.equal (canonicalDigest payload) recorded then throw "ANAL-009--011 complete result vector changed"
 let extent ← independentSourceExtent inventory analysis files extracted
 pure (recorded,extent)
end SFT.Chemistry.PhotoluminescenceSource
'''.replace('AUTHS','['+','.join('('+q(a)+','+q(b)+')'for a,b in ns['AUTHORITIES'])+']')
(r/'PhotoluminescenceSource.lean').write_text(s)
b=(w/'build_raman2025_core.py').read_text().replace("['RamanTransitionIntensity']","['PhotoluminescenceSource']").replace('2025','2026').replace('raman2026_program_native','raman2026_validation_native');(w/'build_raman2026_surface.py').write_text(b)
