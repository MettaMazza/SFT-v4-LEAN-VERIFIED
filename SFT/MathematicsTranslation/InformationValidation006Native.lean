import SFT.MathematicsTranslation.InformationValidation006Execution
namespace SFT.MathematicsTranslation.InformationValidation006Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  InformationValidationExecution.beginExecution decode InformationValidation006Execution.specification
    InformationValidation006Execution.binding files host implementation authority
    ⟨"sft-information-science-valid-001-012-independent-python/1", "sha256:8e6f0bf5d3569ba99876e5534459bb379fe934fd9aadd793c1f5e3cd820e758d"⟩

end SFT.MathematicsTranslation.InformationValidation006Native
