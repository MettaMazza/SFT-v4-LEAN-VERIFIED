import SFT.MathematicsTranslation.DataRecords012Execution
namespace SFT.MathematicsTranslation.DataRecords012Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  DataRecordsCustodyExecution.beginExecution decode DataRecords012Execution.specification
    DataRecords012Execution.binding files host implementation authority
    ⟨"sft-information-science-record-001-012-independent-python/1", "sha256:6c5a3e1c62d1fd22be94aac2acfa5fa388fcaa7189c7fde4132e37da36ce2be4"⟩

end SFT.MathematicsTranslation.DataRecords012Native
