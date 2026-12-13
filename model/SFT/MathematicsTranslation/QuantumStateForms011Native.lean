import SFT.MathematicsTranslation.QuantumStateForms011Execution
namespace SFT.MathematicsTranslation.QuantumStateForms011Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumStateExecution.beginExecution decode QuantumStateForms011Execution.specification
    QuantumStateForms011Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-qstatex-001-028-independent-python/1", "sha256:d3176c8bd387bb5eda168956b7735674c8c21cf5ee5375bc3d210be89313e24d"⟩

end SFT.MathematicsTranslation.QuantumStateForms011Native
