import SFT.MathematicsTranslation.Analysis002Execution
namespace SFT.MathematicsTranslation.Analysis002Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  AnalysisExecution.beginExecution decode Analysis002Execution.specification
    Analysis002Execution.binding files host implementation authority
    ⟨"sft-mathematics-anal-001-016-independent-python/1", "sha256:7c26834fc8e93af7cdaf8629b4857005170825094c31fcee6d25bb057e89a265"⟩

end SFT.MathematicsTranslation.Analysis002Native
