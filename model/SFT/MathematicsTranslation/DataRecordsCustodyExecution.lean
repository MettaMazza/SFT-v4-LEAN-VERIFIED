import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.MathematicsTranslation.DataRecordsExternal
import SFT.MathematicsTranslation.DataRecordsCustodyIndependent

namespace SFT.MathematicsTranslation.DataRecordsCustodyExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep DataRecordsExternal.Snapshot) := do
  let manifest ← ExtendedAssembly.assemble decode "sft/information_science/generated_law.py" [] b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← DataRecords.empiricalRegistration s executed
  match InformationKernel.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← DataRecordsCustodyIndependent.reconstruct s.claimId sealedDoc
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (DataRecordsExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.DataRecordsCustodyExecution
