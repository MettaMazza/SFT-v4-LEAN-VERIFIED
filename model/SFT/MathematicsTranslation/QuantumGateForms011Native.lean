import SFT.MathematicsTranslation.QuantumGateForms011Execution
namespace SFT.MathematicsTranslation.QuantumGateForms011Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumGateExecution.beginExecution decode QuantumGateForms011Execution.specification
    QuantumGateForms011Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-gatex-001-022-independent-python/1", "sha256:cfbab36a1ed3c5571bcfe64bb901fbc3e8a4c3df148ee9e538dd093ddde1af9b"⟩

end SFT.MathematicsTranslation.QuantumGateForms011Native
