import SFT.MathematicsTranslation.SourceAssembly
import SFT.MathematicsTranslation.CombExternal
import SFT.MathematicsTranslation.CombIndependent

namespace SFT.MathematicsTranslation.CombExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep CombExternal.Snapshot) := do
  let manifest ← SourceAssembly.assemble decode b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← Comb.empiricalRegistration s executed
  match SourceAssembly.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← CombIndependent.reconstruct s.claimId sealedDoc
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (CombExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.CombExecution
