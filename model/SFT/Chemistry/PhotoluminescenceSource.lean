import SFT.Chemistry.NMRSourceSurface
namespace SFT.Chemistry.PhotoluminescenceSource
open SFT.Host NuclideCarrierAnalysis
abbrev V := Canonical.Value
abbrev digest := NMRSourceSurface.digest
abbrev canonicalDigest := NMRSourceSurface.canonicalDigest
-- The original PDF/XML/workbook host parsers supply these extracted views.
-- Raw source bytes and authority identities are checked independently below.
set_option genInjectivity false in
structure Extracted where
 path : String
 pdfPages : Nat
 xmlParsed : Bool
 workbookOpened : Bool

theorem Extracted.mk.inj {x0 x1 x2 x3 y0 y1 y2 y3} (h : Extracted.mk x0 x1 x2 x3 = Extracted.mk y0 y1 y2 y3) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl⟩

theorem Extracted.mk.inj_iff {x0 x1 x2 x3 y0 y1 y2 y3} : Extracted.mk x0 x1 x2 x3 = Extracted.mk y0 y1 y2 y3 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 := by
  constructor
  · exact Extracted.mk.inj
  · rintro ⟨h0, h1, h2, h3⟩
    cases h0
    cases h1
    cases h2
    cases h3
    rfl

set_option genInjectivity false in
structure Extent where
 pdfPages : Nat
 htmlDocuments : Nat
 xmlDocuments : Nat
 workbooks : Nat
 sourceBytes : Nat

theorem Extent.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Extent.mk x0 x1 x2 x3 x4 = Extent.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Extent.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Extent.mk x0 x1 x2 x3 x4 = Extent.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Extent.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def countsValue (x : Extent) : V := .object [
 ("pdf_pages",.integer (.ofNat x.pdfPages)),("html_documents",.integer (.ofNat x.htmlDocuments)),
 ("xml_documents",.integer (.ofNat x.xmlDocuments)),("workbooks",.integer (.ofNat x.workbooks))]
def authorities : List (String × String) := [("audits/CHEMISTRY_ANAL_001_022_FAMILY_BOUNDARY_2026-07-28.json","sha256:605cddeba92d16b319a24297668554cc206e625f5289cded52577ca887248260"),("audits/CHEMISTRY_ANAL_009_011_PHOTOLUMINESCENCE_FAMILY_BOUNDARY_2026-07-28.json","sha256:abd1218984c3238bf2e0234cd14642140c3a51461c6a0a08315798e5cc053f87"),("experiments/external_sources/chemistry/anal_009_011_photoluminescence_family_source_identity_registry_v1.json","sha256:56a97fb99d5e8e3ea34f6ce2da2d35a5bf40b8ec11bba33ac0cda4337a29ffee"),("experiments/external_sources/chemistry/anal_009_011_source_transport_addendum_v1.json","sha256:48c16145e6c72d6661a0fd5b997a62e1009dc405cd5e59bd25eb583612215681"),("sft/chemistry/raman_transition_intensity_law_v1.py","sha256:b8d8ce4740521931e64588335268302023407ed1b7f01b672f85899fe8e80566"),("sft/chemistry/fluorescence_yield_lifetime_law_v1.py","sha256:754e99e4a11edf4c20aa0eb277f3a388eee512937e3c7298e622417f7dd9facb"),("sft/chemistry/phosphorescence_intersystem_law_v1.py","sha256:36f3aa37be7ed7cfea20be8d789640e4156e249bcbfc098156ec6c2854bba3e6"),("experiments/external_sources/chemistry/anal_009_target_identities_v1.json","sha256:59f114b3e9b20f13a3be811fbea54233410d70d7ba8b7f44800af289361482cb"),("experiments/external_sources/chemistry/anal_010_target_identities_v1.json","sha256:f41465a32adc40721f2e94f2318e45bafd0254a90139b4e07030f6cb970f2bfc"),("experiments/external_sources/chemistry/anal_011_target_identities_v1.json","sha256:191ee56fbeb3c7ae7f4229a7770700fd8b7a6be196f1b4985cd39cd0e58f3817"),("experiments/sealed_predictions/chemistry_anal_009_pre_source_v1.json","sha256:97a2badefd0519dd5a09456509052715f041a090c7aa6a8d17545084d48745e5"),("experiments/sealed_predictions/chemistry_anal_010_pre_source_v1.json","sha256:031795365ba9c851efd248db8bdcbe511508acd45b725e1cdceb0d4f188bc040"),("experiments/sealed_predictions/chemistry_anal_011_pre_source_v1.json","sha256:7b15df79150cf4f81a518a349441d599ee492df9a1917623dbc23da095e9a800"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/source-inventory-v1.json","sha256:5f81a4c8a0dafb2f56d1f6953bb3ff25b7500e89a55df021945fae94c46a3539"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/complete-postseal-analysis-v1.json","sha256:1f6c5dc5b6ef598d38b1f3857b677e9188f3b35d36d0bb821e68b03d8c3566eb"),("tools/capture_chemistry_anal_009_011_sources_v1.py","sha256:72431e3705ee23247d398c5c68e2d351f4fc00c4aaa6897869144aecc571d05b"),("tools/build_chemistry_anal_009_011_external_v1.py","sha256:5031f56535ef0a4ca908fe596ccb57a5d3a95a534a88585b7db05d70f806f95c"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-raman-standards.html","sha256:4859c291440dfe2ff29a09959b19dd6cc49bf3613419fed8d6b3a807b8f1984b"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-srm-2241-certificate.pdf","sha256:13915961ce4c6f8f3cdbd0f29e808378311134da367e64fb68d608082e77a755"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-srm-2242a-product.html","sha256:6f9592f36bf54821eaa92cf356b7367e5674732fb6667c3a2a0ffd334f40a023"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-srm-2242a-certificate.pdf","sha256:0251be4d706bf7995bfb498b388ea5b7f83198e908404d5ad543028f8d126105"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/iupac-fluorescence-standards-2010.html","sha256:43a60fbe481e09e8ecacd4a3b3d1ba6c28d4130ad881b953a224a760b04a0809"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/iupac-photoluminescence-quantum-yield-2011.pdf","sha256:56c0200dd81f9fe5f5069c1c35f73b9e985131b120ffbf01b5779547538dac9c"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-srm-2941a-product.html","sha256:b0b6c98e738e5fadede807904439a563dfe441b4c93ea8e7aa663143862f910a"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-srm-2941a-certificate.pdf","sha256:eabaa9e03c882ba9b90a39f22fd6f58384d16c14604857a3d3b1a259ae4ffe31"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-ir-7458-fluorescence-guide.pdf","sha256:ebbf94956e62fae6ec89c6d404e780f4a6bdc94675036c1b37204b7652f24deb"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/uc-fluorescence-lifetime-standards-2007.pdf","sha256:8b3f88fd661a37c945f16b4803b255c04020315e0c9c7689aaafbe691913edf7"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-pash-phosphorescence-identity.html","sha256:09e1211c7774ad102c5c1ca82eb556d71ba35be0c0fbe707d318b4b810326810"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nlm-pash-phosphorescence-article.xml","sha256:91614ab4059c889600314f105d1fa311f3b417d2bff4d1e4d9124ae23fa7f520"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/iupac-phosphorescence-lifetime.html","sha256:86bf5d7ea1bb32e0fa70b0877abadd1050eca6dfa5634a342e089993f19c48d9"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-srm-2242a-product-linked-1.xlsx","sha256:63259c6407b4b2e92ff016fc8e910ec1d4ac4f3be6d396ae511fc66ce2f761ea"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/nist-srm-2941a-product-linked-1.xlsx","sha256:8a338c3e8bcd86312b0784d26c03c0e48713bb46dd659d4431949969be15a3af"),("experiments/external_sources/chemistry/snapshots/anal-009-011-photoluminescence-v1/pmc6688180-oa-manifest.xml","sha256:60a932ee77ee81908ba0f3dd1f80dbe3407bfa7a9770a974e1a73b9d85cdc8cf")]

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
