import SFT.MathematicsTranslation.CoarseObservation003Execution
namespace SFT.MathematicsTranslation.CoarseObservation003Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  CoarseObservationExecution.beginExecution decode CoarseObservation003Execution.specification
    CoarseObservation003Execution.binding files host implementation authority
    ⟨"sft-information-science-coarse-001-012-independent-python/1", "sha256:92a02490d29e0b39e6e9646aea143021c76a693e26b974bc9174bd5c1e9b98aa"⟩

end SFT.MathematicsTranslation.CoarseObservation003Native
