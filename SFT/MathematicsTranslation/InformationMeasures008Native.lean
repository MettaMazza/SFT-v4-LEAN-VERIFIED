import SFT.MathematicsTranslation.InformationMeasures008Execution
namespace SFT.MathematicsTranslation.InformationMeasures008Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  InformationMeasuresExecution.beginExecution decode InformationMeasures008Execution.specification
    InformationMeasures008Execution.binding files host implementation authority
    ⟨"sft-information-science-measure-001-016-independent-python/1", "sha256:c56fec9da954374b54abcefce3ee6fde86e0e78cf5a304e24a58a18b3e06af67"⟩

end SFT.MathematicsTranslation.InformationMeasures008Native
