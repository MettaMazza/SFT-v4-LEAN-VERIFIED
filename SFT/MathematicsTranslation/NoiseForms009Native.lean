import SFT.MathematicsTranslation.NoiseForms009Execution
namespace SFT.MathematicsTranslation.NoiseForms009Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  NoiseFormsExecution.beginExecution decode NoiseForms009Execution.specification
    NoiseForms009Execution.binding files host implementation authority
    ⟨"sft-information-science-noise-001-012-independent-python/1", "sha256:dc092d32706e86cbcecb985f5f6c2c37cd076690865837ff340144d40b0b1447"⟩

end SFT.MathematicsTranslation.NoiseForms009Native
