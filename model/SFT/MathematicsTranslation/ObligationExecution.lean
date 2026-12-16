import SFT.MathematicsTranslation.ObligationProgram
import SFT.MathematicsTranslation.ObligationIndependent
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ObligationExecution
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source HandoffSource
open SFT.Translation1500Sources DerivationSteps

set_option genInjectivity false in
structure Binding where
  kind : Kind
  claim : String
  fixedPaths : List String
  expectedManifest : String
  validatorPath : String
  validatorHash : String
  validator : SourceAssembly.ArchivedValidator

theorem Binding.mk.inj {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} (h : Binding.mk x0 x1 x2 x3 x4 x5 x6 = Binding.mk y0 y1 y2 y3 y4 y5 y6) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

theorem Binding.mk.inj_iff {x0 x1 x2 x3 x4 x5 x6 y0 y1 y2 y3 y4 y5 y6} : Binding.mk x0 x1 x2 x3 x4 x5 x6 = Binding.mk y0 y1 y2 y3 y4 y5 y6 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 ∧ x5 = y5 ∧ x6 = y6 := by
  constructor
  · exact Binding.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4, h5, h6⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    cases h5
    cases h6
    rfl


def execute (b : Binding) (decode : ByteArray → Except String Value) (files : List File)
    (authority : List String) : Except String Value := do
  let dir := "claims/" ++ b.claim ++ "/"
  let load := fun path => do decode (← fileBytes files path)
  let validity := b.kind == .sourceValidity
  let spec ← load (dir ++ (if validity then "derivation_spec_v2.json" else "derivation_spec_v1.json"))
  let deps ← RegisteredDerivation.names spec "dependencies"
  let mut certs : List Certificate := []
  for f in files do
    if deps.any (fun cid => SFT.Host.Text.isPrefix ("claims/" ++ cid ++ "/certificate").toUTF8.data.toList f.path.toUTF8.data.toList &&
        SFT.Host.Text.isPrefix ".json".toUTF8.data.toList.reverse f.path.toUTF8.data.toList.reverse && ((SFT.Host.Text.chars f.path).filter (· == '/')).length == 2) then
      certs := ⟨f.path,← decode f.bytes⟩ :: certs
  let linked ← if validity then do
    let sb ← load (dir ++ "source_binding_v2.json")
    pure [← str sb "source_statement_path",← str sb "source_file_path"]
    else pure []
  let paths := (b.fixedPaths ++ linked ++ (← dependencies deps (← load "census/claims.json") certs)).eraseDups
  let pairs ← paths.mapM fun p => do pure (p,fileHash (← fileBytes files p))
  let manifest := Value.array ((sortFields pairs).map fun (p,h) => .object [("path",.text p),("content_hash",.text h)])
  let source := CanonicalExecutionChunks.identity manifest
  unless source == b.expectedManifest do throw "source manifest differs from registered certificate"
  unless fileHash (← fileBytes files b.validatorPath) == b.validatorHash do throw "validator source changed"
  match ← ObligationProgram.run b.kind spec source authority with
  | .error halt => return halt
  | .ok body =>
    let sealedDoc ← SourceAssembly.sealedDerivation body (CanonicalExecutionChunks.identity body)
    let reply ← ObligationIndependent.verify b.kind b.claim decode files sealedDoc
    let (review,issues) ← SourceAssembly.independentReview b.validator sealedDoc reply
    let evidence := [("sealed",sealedDoc),("manifest",manifest),("independent",reply),
      ("independent_exit",Value.integer 0),("external_validation_with_archived_identity",review),
      ("certificate_hash",← field review "certificate_hash"),
      ("external_validation_hash_with_archived_identity",.text (CanonicalExecutionChunks.identity review))]
    if !issues.isEmpty then return .object (evidence ++ [("halt",.text "independent_validation"),("violations",.array issues)])
    return .object evidence
end SFT.MathematicsTranslation.ObligationExecution
