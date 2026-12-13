import SFT.MathematicsTranslation.Algebra004Execution
namespace SFT.MathematicsTranslation.Algebra004Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  AlgebraExecution.beginExecution decode Algebra004Execution.specification
    Algebra004Execution.binding files host implementation authority
    ⟨"sft-mathematics-alg-001-016-independent-python/1", "sha256:78c92b5bf7a48b6684ca05acbc7f368a38ca53b44f761f26829ce6493dfa4158"⟩

end SFT.MathematicsTranslation.Algebra004Native
