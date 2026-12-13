import SFT.MathematicsTranslation.MathHandoff005Execution
namespace SFT.MathematicsTranslation.MathHandoff005Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  MathHandoffExecution.beginExecution decode MathHandoff005Execution.specification
    MathHandoff005Execution.binding files host implementation authority
    ⟨"sft-mathematics-hand-001-006-independent-python/1", "sha256:156d1f360046a7b5846113a1b188a89c69fd687864e7ef41f93614b15c25db35"⟩

end SFT.MathematicsTranslation.MathHandoff005Native
