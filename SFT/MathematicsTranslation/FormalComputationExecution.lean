import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.MathematicsTranslation.FormalComputationExternal
import SFT.MathematicsTranslation.FormalComputationIndependent

namespace SFT.MathematicsTranslation.FormalComputationExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep FormalComputationExternal.Snapshot) := do
  let manifest ← ExtendedAssembly.assemble decode "sft/computation/generated_law.py" [] b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← FormalComputation.empiricalRegistration s executed
  match FormalKernel.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← FormalComputationIndependent.reconstruct s.claimId sealedDoc
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (FormalComputationExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.FormalComputationExecution
