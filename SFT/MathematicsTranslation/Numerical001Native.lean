import SFT.MathematicsTranslation.Numerical001Execution
namespace SFT.MathematicsTranslation.Numerical001Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  NumericalExecution.beginExecution decode Numerical001Execution.specification
    Numerical001Execution.binding files host implementation authority
    ⟨"sft-mathematics-num-001-012-independent-python/1", "sha256:748975a26a9f348a85e9321a9ed8d0c971ac1c34dcb1cdd0544efb5a30b4e023"⟩

end SFT.MathematicsTranslation.Numerical001Native
