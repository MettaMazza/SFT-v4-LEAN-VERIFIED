import SFT.MathematicsTranslation.Equation009Execution
namespace SFT.MathematicsTranslation.Equation009Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  EquationExecution.beginExecution decode Equation009Execution.specification
    Equation009Execution.binding files host implementation authority
    ⟨"sft-mathematics-eqn-001-012-independent-python/1", "sha256:e4bea973906d6654565f13af227e8cd674e99c2d6fcb7337bbfe5039e19ac4a6"⟩

end SFT.MathematicsTranslation.Equation009Native
