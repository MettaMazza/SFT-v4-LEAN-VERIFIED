import SFT.MathematicsTranslation.NoiseForms012Execution
namespace SFT.MathematicsTranslation.NoiseForms012Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  NoiseFormsExecution.beginExecution decode NoiseForms012Execution.specification
    NoiseForms012Execution.binding files host implementation authority
    ⟨"sft-information-science-noise-001-012-independent-python/1", "sha256:dc092d32706e86cbcecb985f5f6c2c37cd076690865837ff340144d40b0b1447"⟩

end SFT.MathematicsTranslation.NoiseForms012Native
