import SFT.MathematicsTranslation.ExtendedAssembly
import SFT.MathematicsTranslation.QuantumSimulationExternal
import SFT.MathematicsTranslation.QuantumSimulationIndependent

namespace SFT.MathematicsTranslation.QuantumSimulationExecution
open SFT.Host.Canonical SFT.Chemistry ValidationVectorV2Source

def beginExecution (decode : ByteArray → Except String Value) (s : LawSpec)
    (b : SourceAssembly.Binding) (files : List File) (host implementation : String) (authority : List String)
    (validator : SourceAssembly.ArchivedValidator)
    : Except String (SourceAssembly.ReviewStep QuantumSimulationExternal.Snapshot) := do
  let manifest ← ExtendedAssembly.assemble decode "sft/quantum_computation/generated_law.py" [] b s.dependencies files
  let executed := CanonicalExecutionChunks.identity manifest
  let reg ← QuantumSimulationForms.empiricalRegistration s executed
  match ReversibleKernel.generatedProgram s reg executed authority with
  | .error halt => return .halt halt
  | .ok body =>
    let sealHash := CanonicalExecutionChunks.identity body
    let sealedDoc ← SourceAssembly.sealedDerivation body sealHash
    let (independent,status) ← QuantumSimulationIndependent.reconstruct s.claimId sealedDoc
    SourceAssembly.afterIndependent sealedDoc manifest independent status validator
      (QuantumSimulationExternal.validate s decode files sealHash host implementation)

end SFT.MathematicsTranslation.QuantumSimulationExecution
