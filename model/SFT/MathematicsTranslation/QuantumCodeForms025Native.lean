import SFT.MathematicsTranslation.QuantumCodeForms025Execution
namespace SFT.MathematicsTranslation.QuantumCodeForms025Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumCodeExecution.beginExecution decode QuantumCodeForms025Execution.specification
    QuantumCodeForms025Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-qcodex-001-032-independent-python/1", "sha256:4b4f6a419a50381ca76e4c74e00ed9469233cb20edfcd106a68151febb4edc75"⟩

end SFT.MathematicsTranslation.QuantumCodeForms025Native
