import SFT.Chemistry.NMRExactTranslations
import SFT.Chemistry.CrossPropertyMolecularVectorSource
namespace SFT.Chemistry.NMRSourceSurface
open SFT.Host NuclideCarrierAnalysis
abbrev V := Canonical.Value
-- PDF extraction and BeautifulSoup text extraction enter at the same explicit
-- host-library boundary as the other source validators. No cleaning is applied.
set_option genInjectivity false in
structure Extracted where
 path : String
 pages : List String
 htmlText : String

theorem Extracted.mk.inj {x0 x1 x2 y0 y1 y2} (h : Extracted.mk x0 x1 x2 = Extracted.mk y0 y1 y2) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  cases h
  exact ⟨rfl, rfl, rfl⟩

theorem Extracted.mk.inj_iff {x0 x1 x2 y0 y1 y2} : Extracted.mk x0 x1 x2 = Extracted.mk y0 y1 y2 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 := by
  constructor
  · exact Extracted.mk.inj
  · rintro ⟨h0, h1, h2⟩
    cases h0
    cases h1
    cases h2
    rfl


def digest (bytes : ByteArray) : String := Text.append "sha256:" (SHA256Window.digest bytes)
def canonicalDigest (v : V) : String := digest (CrossPropertyMolecularVectorSource.payloadRender v).toUTF8

def pageRecord (number : Nat) (value : String) : V :=
 .object [("page",.integer (.ofNat number)),("character_count",.integer (.ofNat (Text.chars value).length)),
  ("text_sha256",.text (digest value.toUTF8))]

def documentRecord (value : String) : V :=
 .object [("character_count",.integer (.ofNat (Text.chars value).length)),("text_sha256",.text (digest value.toUTF8))]

def sourceSurface (inventory analysis : V) (files : List Snapshot) (extracted : List Extracted) :
 Except String (Nat × Nat × Nat × Nat) := do
 let fs ← fields inventory
 let recorded ← field inventory "inventory_payload_sha256" >>= text
 let payload : V := .object (fs.filter (fun (k,_)=> !Text.equal k "inventory_payload_sha256"))
 if !Text.equal (canonicalDigest payload) recorded then throw "NMR source inventory payload changed"
 let sources ← field inventory "sources" >>= array
 let reconstruction ← field analysis "complete_source_reconstruction"
 let (pages,htmls,characters,sourceBytes) ← sources.foldlM (fun (totals : Nat × Nat × Nat × Nat) source => do
  let path ← field source "path" >>= text
  let bytes ← SFT.Materials.MaterialSource.readSnapshot files path
  let expectedBytes ← field source "byte_count" >>= nat
  let expectedHash ← field source "sha256" >>= text
  let hash := digest bytes
  if bytes.size != expectedBytes || !Text.equal hash expectedHash then
   throw (Text.append "captured NMR source changed: " path)
  let name := String.ofList (((Text.chars path).splitOn '/').getLast!)
  let stored ← field reconstruction name
  let storedBytes ← field stored "byte_count" >>= nat
  let storedHash ← field stored "sha256" >>= text
  if storedBytes != bytes.size || !Text.equal storedHash hash then throw "NMR reconstructed source identity changed"
  let kind ← field source "media_kind" >>= text
  if Text.equal kind "pdf" || Text.equal kind "html" then
   let input ← match extracted.find? (fun x=>Text.equal x.path path) with
    | none => .error (Text.append "source extraction absent: " path)
    | some value => .ok value
   if Text.equal kind "pdf" then
    let rebuilt : V := .array ((input.pages.zipIdx 1).map (fun (value,n)=>pageRecord n value))
    let expected ← field stored "complete_page_vector"
    if !equal rebuilt expected then throw "complete IUPAC PDF surface changed"
    pure (totals.1+input.pages.length,totals.2.1,totals.2.2.1+(input.pages.map (fun x=>(Text.chars x).length)).sum,totals.2.2.2+bytes.size)
   else
    let expected ← field stored "complete_document_text"
    if !equal (documentRecord input.htmlText) expected then throw "complete NMR HTML surface changed"
    pure (totals.1,totals.2.1+1,totals.2.2.1+(Text.chars input.htmlText).length,totals.2.2.2+bytes.size)
  else pure (totals.1,totals.2.1,totals.2.2.1,totals.2.2.2+bytes.size)) (0,0,0,0)
 let expectedSources ← field analysis "complete_source_count" >>= nat
 let expectedPages ← field analysis "complete_pdf_page_count" >>= nat
 let expectedHtmls ← field analysis "complete_html_document_count" >>= nat
 let expectedCharacters ← field analysis "complete_extracted_character_count" >>= nat
 if sources.length != expectedSources || pages != expectedPages || htmls != expectedHtmls || characters != expectedCharacters then
  throw "complete NMR source surface count changed"
 pure (sources.length,pages,htmls,sourceBytes)
end SFT.Chemistry.NMRSourceSurface
