import SFT.MathematicsTranslation.Optimization010Execution
namespace SFT.MathematicsTranslation.Optimization010Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  OptimizationExecution.beginExecution decode Optimization010Execution.specification
    Optimization010Execution.binding files host implementation authority
    ⟨"sft-mathematics-opt-001-016-independent-python/1", "sha256:1d53d4a1f9a48a8e8294969a00f46938441da4dc9291680d3259920c84231ed1"⟩

end SFT.MathematicsTranslation.Optimization010Native
