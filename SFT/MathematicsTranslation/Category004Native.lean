import SFT.MathematicsTranslation.Category004Execution
namespace SFT.MathematicsTranslation.Category004Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  CategoryExecution.beginExecution decode Category004Execution.specification
    Category004Execution.binding files host implementation authority
    ⟨"sft-mathematics-cat-001-012-independent-python/1", "sha256:a96cf72be039c00bfab358355496605649b65b7b1277599ba6d2fed859448533"⟩

end SFT.MathematicsTranslation.Category004Native
