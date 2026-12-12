import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.MathematicsTranslation.InformationHandoffExternal
import SFT.MathematicsTranslation.InformationHandoffIndependent

namespace SFT.MathematicsTranslation.InformationHandoffExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep InformationHandoffExternal.Snapshot) := do
  let manifest ← ExtendedAssembly.assemble decode "sft/information_science/generated_law.py" ["census/information_science_discipline_current_reconciliation_v19.json"] b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← InformationHandoff.empiricalRegistration s executed
  match InformationKernel.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← InformationHandoffIndependent.reconstruct s.claimId sealedDoc
      (InformationHandoffReconstruction.repository (fun path => do decode (← fileBytes files path)))
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (InformationHandoffExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.InformationHandoffExecution
