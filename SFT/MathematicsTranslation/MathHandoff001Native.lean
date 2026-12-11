import SFT.MathematicsTranslation.MathHandoff001Execution
namespace SFT.MathematicsTranslation.MathHandoff001Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  MathHandoffExecution.beginExecution decode MathHandoff001Execution.specification
    MathHandoff001Execution.binding files host implementation authority
    ⟨"sft-mathematics-hand-001-006-independent-python/1", "sha256:156d1f360046a7b5846113a1b188a89c69fd687864e7ef41f93614b15c25db35"⟩

end SFT.MathematicsTranslation.MathHandoff001Native
