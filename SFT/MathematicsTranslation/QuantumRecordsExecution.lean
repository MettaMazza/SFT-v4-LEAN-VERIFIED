import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.MathematicsTranslation.QuantumRecordsExternal
import SFT.MathematicsTranslation.QuantumRecordsIndependent

namespace SFT.MathematicsTranslation.QuantumRecordsExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep QuantumRecordsExternal.Snapshot) := do
  let manifest ← ExtendedAssembly.assemble decode "sft/information_science/generated_law.py" [] b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← QuantumRecords.empiricalRegistration s executed
  match InformationKernel.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← QuantumRecordsIndependent.reconstruct s.claimId sealedDoc
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (QuantumRecordsExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.QuantumRecordsExecution
