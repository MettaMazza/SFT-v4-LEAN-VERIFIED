import SFT.MathematicsTranslation.OnePresentationProgram
import SFT.MathematicsTranslation.OnePresentationObservation
import SFT.MathematicsTranslation.OnePresentationIndependent
namespace SFT.MathematicsTranslation.OnePresentationExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source
def paths : List String := ["claims/SFT-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002/execution.py", "experiments/foundation/SFT-EXP-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002-E1/registration.json", "experiments/foundation/SFT-EXP-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002-E1/v2_target.json", "prior-work-ledger/one_pure_consciousness_observation_v1.json", "sft/claim_evidence/custody.py", "sft/claim_evidence/fold_language.py", "sft/claim_evidence/hostile.py", "sft/engine/empirical.py", "sft/engine/isolation.py", "sft/foundation/one_consciousness.py"]
def manifestHash := "sha256:8b78f063ab9217ba2d7ad7c572f3571456ed79878ea6697792696ebaa2f444a7"
def validatorPath := "claims/SFT-FOUNDATION-ONE-PURE-CONSCIOUSNESS-002/independent_validator.py"
def validatorFileHash := "sha256:55c6af6612d4f299f90554121d1206553eacf1816b62fa95df84b801026856b0"
def identity : SourceAssembly.ArchivedValidator := ⟨"sft-foundation-one-pure-consciousness-002-independent-python/1","sha256:2729cb916f16ee890ada53b10805a6630ed28f7196ad1b3b833fbaa9c4dc63b3"⟩

def beginExecution (decode : ByteArray → Except String Value) (files : List File)
    (host implementation : String) (authority : List String) :
    Except String (SourceAssembly.ReviewStep OnePresentationObservation.Snapshot) := do
  let pairs ← paths.mapM fun path => do return (path,fileHash (← fileBytes files path))
  let manifest := Value.array ((sortFields pairs).map fun (p,h) => .object [("path",.text p),("content_hash",.text h)])
  let source := CanonicalExecutionChunks.identity manifest
  if source != manifestHash then throw "One presentation input manifest changed"
  if fileHash (← fileBytes files validatorPath) != validatorFileHash then throw "One presentation independent source changed"
  match OnePresentationProgram.run source authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let response ← OnePresentationIndependent.reconstruct sealedDoc
    SourceAssembly.afterIndependent sealedDoc manifest response 0 identity
      (OnePresentationObservation.validate decode files sealHash host implementation)

end SFT.MathematicsTranslation.OnePresentationExecution
