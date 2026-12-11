import SFT.MathematicsTranslation.Order003Execution
namespace SFT.MathematicsTranslation.Order003Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  OrderExecution.beginExecution decode Order003Execution.specification
    Order003Execution.binding files host implementation authority
    ⟨"sft-mathematics-order-001-012-independent-python/1", "sha256:871783297853c6b01f73644fcd634e614ca2c480f8222526e53c43c8d23ec7aa"⟩

end SFT.MathematicsTranslation.Order003Native
