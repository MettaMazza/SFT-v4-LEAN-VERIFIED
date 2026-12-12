import SFT.MathematicsTranslation.InformationMeasures009Execution
namespace SFT.MathematicsTranslation.InformationMeasures009Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  InformationMeasuresExecution.beginExecution decode InformationMeasures009Execution.specification
    InformationMeasures009Execution.binding files host implementation authority
    ⟨"sft-information-science-measure-001-016-independent-python/1", "sha256:c56fec9da954374b54abcefce3ee6fde86e0e78cf5a304e24a58a18b3e06af67"⟩

end SFT.MathematicsTranslation.InformationMeasures009Native
