import SFT.MathematicsTranslation.SemanticRecords011Execution
namespace SFT.MathematicsTranslation.SemanticRecords011Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SemanticRecordsExecution.beginExecution decode SemanticRecords011Execution.specification
    SemanticRecords011Execution.binding files host implementation authority
    ⟨"sft-information-science-sem-001-012-independent-python/1", "sha256:3c831ef633a83b1b516d00a133785c53a07560dca5a7e059bdf8f7e8dfa5ad32"⟩

end SFT.MathematicsTranslation.SemanticRecords011Native
