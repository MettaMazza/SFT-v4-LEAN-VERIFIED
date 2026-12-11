import SFT.MathematicsTranslation.Category008Execution
namespace SFT.MathematicsTranslation.Category008Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  CategoryExecution.beginExecution decode Category008Execution.specification
    Category008Execution.binding files host implementation authority
    ⟨"sft-mathematics-cat-001-012-independent-python/1", "sha256:a96cf72be039c00bfab358355496605649b65b7b1277599ba6d2fed859448533"⟩

end SFT.MathematicsTranslation.Category008Native
