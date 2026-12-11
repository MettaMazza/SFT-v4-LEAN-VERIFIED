import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.MathematicsTranslation.MathHandoffExternal
import SFT.MathematicsTranslation.MathHandoffIndependent

namespace SFT.MathematicsTranslation.MathHandoffExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep MathHandoffExternal.Snapshot) := do
  let manifest ← ExtendedAssembly.assemble decode "sft/mathematics/generated_law.py" ["census/mathematics_discipline_current_reconciliation_v22.json"] b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← MathHandoff.empiricalRegistration s executed
  match SourceAssembly.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← MathHandoffIndependent.reconstruct s.claimId sealedDoc (fun i =>
      ReconciliationWitness.readWitness ReconciliationWitness.handWitness i decode files MathHandoffExternal.vectorPath MathHandoffExternal.vectorHash)
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (MathHandoffExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.MathHandoffExecution
