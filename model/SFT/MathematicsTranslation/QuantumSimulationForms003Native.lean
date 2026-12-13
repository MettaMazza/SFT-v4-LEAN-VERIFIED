import SFT.MathematicsTranslation.QuantumSimulationForms003Execution
namespace SFT.MathematicsTranslation.QuantumSimulationForms003Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumSimulationExecution.beginExecution decode QuantumSimulationForms003Execution.specification
    QuantumSimulationForms003Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-qsimx-001-024-independent-python/1", "sha256:a4227680778da04359aa807877d08ea908406f29cc09aa78146695820f6b0a2f"⟩

end SFT.MathematicsTranslation.QuantumSimulationForms003Native
