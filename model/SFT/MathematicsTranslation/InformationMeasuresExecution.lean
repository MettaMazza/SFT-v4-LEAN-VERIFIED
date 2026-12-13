import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.MathematicsTranslation.InformationMeasuresExternal
import SFT.MathematicsTranslation.InformationMeasuresIndependent

namespace SFT.MathematicsTranslation.InformationMeasuresExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep InformationMeasuresExternal.Snapshot) := do
  let manifest ← ExtendedAssembly.assemble decode "sft/information_science/generated_law.py" [] b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← InformationMeasures.empiricalRegistration s executed
  match InformationKernel.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← InformationMeasuresIndependent.reconstruct s.claimId sealedDoc
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (InformationMeasuresExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.InformationMeasuresExecution
