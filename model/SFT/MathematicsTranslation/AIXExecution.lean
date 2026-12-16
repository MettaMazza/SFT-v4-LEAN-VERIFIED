import SFT.MathematicsTranslation.AIXAttention
import SFT.MathematicsTranslation.AIXLearning
import SFT.MathematicsTranslation.AIXIndependent

import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.AIXExecution
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

set_option genInjectivity false in
structure Binding where
  paths : List String
  manifestHash : String
  validatorPath : String
  validatorDigest : String
  validator : SourceAssembly.ArchivedValidator

theorem Binding.mk.inj {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} (h : Binding.mk x0 x1 x2 x3 x4 = Binding.mk y0 y1 y2 y3 y4) : x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  cases h
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

theorem Binding.mk.inj_iff {x0 x1 x2 x3 x4 y0 y1 y2 y3 y4} : Binding.mk x0 x1 x2 x3 x4 = Binding.mk y0 y1 y2 y3 y4 ↔ x0 = y0 ∧ x1 = y1 ∧ x2 = y2 ∧ x3 = y3 ∧ x4 = y4 := by
  constructor
  · exact Binding.mk.inj
  · rintro ⟨h0, h1, h2, h3, h4⟩
    cases h0
    cases h1
    cases h2
    cases h3
    cases h4
    rfl


def execute (selected : String) (binding : Binding) (files : List File) (authority : List String) :
    Except String Value := do
  let pairs ← binding.paths.mapM fun p => do return (p,fileHash (← fileBytes files p))
  let manifest := Value.array ((sortFields pairs).map fun p =>
    .object [("path",.text p.1),("content_hash",.text p.2)])
  let executed := CanonicalExecutionChunks.identity manifest
  unless executed == binding.manifestHash do throw "AIX source manifest differs from its certificate"
  unless fileHash (← fileBytes files binding.validatorPath) == binding.validatorDigest do
    throw "AIX independent source changed"
  let a ← AIXAttention.specification
  let b ← AIXLearning.specification
  let ids := [a.claimId,b.claimId].eraseDups
  if ids.length != 2 || !a.witnesses.all Witness.passed || !b.witnesses.all Witness.passed then
    throw "AIX family membership or exact operational witness failed"
  FormalKernel.validate a
  FormalKernel.validate b
  let some s := ([a,b].find? fun x => x.claimId == selected) | throw "unknown AIX claim"
  let reg ← FormalKernel.registration s executed
  match FormalKernel.generatedProgram s reg executed authority with
  | .error halt => return halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let reply ← if selected == a.claimId then AIXIndependent.validateAttention sealedDoc
                  else AIXIndependent.validateTeacher sealedDoc
    let (review,issues) ← SourceAssembly.independentReview binding.validator sealedDoc reply
    let evidence := [("sealed",sealedDoc),("manifest",manifest),("independent",reply),
      ("independent_exit",Value.integer 0),("external_validation_with_archived_identity",review),
      ("certificate_hash",← field review "certificate_hash"),
      ("external_validation_hash_with_archived_identity",.text (CanonicalExecutionChunks.identity review))]
    if !issues.isEmpty then return .object (evidence ++ [("halt",.text "independent_validation"),("violations",.array issues)])
    return .object evidence

end SFT.MathematicsTranslation.AIXExecution
