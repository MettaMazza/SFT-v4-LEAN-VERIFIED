import SFT.MathematicsTranslation.NoiseForms002Execution
namespace SFT.MathematicsTranslation.NoiseForms002Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  NoiseFormsExecution.beginExecution decode NoiseForms002Execution.specification
    NoiseForms002Execution.binding files host implementation authority
    ⟨"sft-information-science-noise-001-012-independent-python/1", "sha256:dc092d32706e86cbcecb985f5f6c2c37cd076690865837ff340144d40b0b1447"⟩

end SFT.MathematicsTranslation.NoiseForms002Native
