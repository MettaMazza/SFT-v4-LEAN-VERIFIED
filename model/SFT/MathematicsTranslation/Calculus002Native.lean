import SFT.MathematicsTranslation.Calculus002Execution
namespace SFT.MathematicsTranslation.Calculus002Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  CalculusExecution.beginExecution decode Calculus002Execution.specification
    Calculus002Execution.binding files host implementation authority
    ⟨"sft-mathematics-calc-001-012-independent-python/1", "sha256:4558026e95df186b1d1b68090e37e0505e129bea13f8481b8f4bcb0f438a03a1"⟩

end SFT.MathematicsTranslation.Calculus002Native
