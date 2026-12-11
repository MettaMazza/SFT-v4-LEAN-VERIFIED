import SFT.MathematicsTranslation.Probability014Execution
namespace SFT.MathematicsTranslation.Probability014Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ProbabilityExecution.beginExecution decode Probability014Execution.specification
    Probability014Execution.binding files host implementation authority
    ⟨"sft-mathematics-prob-001-016-independent-python/1", "sha256:ee6a87bef4e8de2accedc73ec49a43532ada7cc0044f510d7738d578f0c4b81f"⟩

end SFT.MathematicsTranslation.Probability014Native
