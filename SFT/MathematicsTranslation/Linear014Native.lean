import SFT.MathematicsTranslation.Linear014Execution
namespace SFT.MathematicsTranslation.Linear014Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  LinearRemainingExecution.beginExecution decode Linear014Execution.specification
    Linear014Execution.binding files host implementation authority
    ⟨"sft-mathematics-linear-001-014-independent-python/1", "sha256:fc184857085309c20ba6e32155523620ad03dfe2620d705693f04b1ac243acf3"⟩

end SFT.MathematicsTranslation.Linear014Native
