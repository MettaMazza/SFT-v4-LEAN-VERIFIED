import SFT.MathematicsTranslation.ThermalRecords004Execution
namespace SFT.MathematicsTranslation.ThermalRecords004Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ThermalRecordsExecution.beginExecution decode ThermalRecords004Execution.specification
    ThermalRecords004Execution.binding files host implementation authority
    ⟨"sft-information-science-therm-001-010-independent-python/1", "sha256:3882b70af437c25da5cbe28586c1abd8aad8fb27a41af518c3a85c84eefc47bb"⟩

end SFT.MathematicsTranslation.ThermalRecords004Native
