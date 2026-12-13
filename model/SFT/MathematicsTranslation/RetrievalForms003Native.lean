import SFT.MathematicsTranslation.RetrievalForms003Execution
namespace SFT.MathematicsTranslation.RetrievalForms003Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  RetrievalFormsExecution.beginExecution decode RetrievalForms003Execution.specification
    RetrievalForms003Execution.binding files host implementation authority
    ⟨"sft-information-science-retr-001-012-independent-python/1", "sha256:cff62a3b7175f7bc46eb0e2f9b1439e6c88ebcde14ada5fcac993d88d488d6ba"⟩

end SFT.MathematicsTranslation.RetrievalForms003Native
