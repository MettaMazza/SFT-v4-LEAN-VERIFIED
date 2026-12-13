import SFT.MathematicsTranslation.QuantumSimulationForms016Execution
namespace SFT.MathematicsTranslation.QuantumSimulationForms016Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumSimulationExecution.beginExecution decode QuantumSimulationForms016Execution.specification
    QuantumSimulationForms016Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-qsimx-001-024-independent-python/1", "sha256:a4227680778da04359aa807877d08ea908406f29cc09aa78146695820f6b0a2f"⟩

end SFT.MathematicsTranslation.QuantumSimulationForms016Native
