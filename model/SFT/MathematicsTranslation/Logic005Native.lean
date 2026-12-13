import SFT.MathematicsTranslation.Logic005Execution
namespace SFT.MathematicsTranslation.Logic005Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  LogicExecution.beginExecution decode Logic005Execution.specification
    Logic005Execution.binding files host implementation authority
    ⟨"sft-mathematics-logic-001-016-independent-python/1", "sha256:2e0509ae33d8450700cb38b58a5d937eda76214786a08941079820b41df92c7d"⟩

end SFT.MathematicsTranslation.Logic005Native
