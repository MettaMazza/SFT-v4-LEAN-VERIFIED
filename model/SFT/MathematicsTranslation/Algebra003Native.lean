import SFT.MathematicsTranslation.Algebra003Execution
namespace SFT.MathematicsTranslation.Algebra003Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  AlgebraExecution.beginExecution decode Algebra003Execution.specification
    Algebra003Execution.binding files host implementation authority
    ⟨"sft-mathematics-alg-001-016-independent-python/1", "sha256:78c92b5bf7a48b6684ca05acbc7f368a38ca53b44f761f26829ce6493dfa4158"⟩

end SFT.MathematicsTranslation.Algebra003Native
