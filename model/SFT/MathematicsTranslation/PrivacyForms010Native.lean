import SFT.MathematicsTranslation.PrivacyForms010Execution
namespace SFT.MathematicsTranslation.PrivacyForms010Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  PrivacyFormsExecution.beginExecution decode PrivacyForms010Execution.specification
    PrivacyForms010Execution.binding files host implementation authority
    ⟨"sft-information-science-priv-001-010-independent-python/1", "sha256:fef54f4cf3b5c9676a199862e80ce4eb98271fdc36ccdf7e27e7855db36e5483"⟩

end SFT.MathematicsTranslation.PrivacyForms010Native
