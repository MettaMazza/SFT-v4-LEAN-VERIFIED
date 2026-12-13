import SFT.MathematicsTranslation.Order002Execution
namespace SFT.MathematicsTranslation.Order002Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  OrderExecution.beginExecution decode Order002Execution.specification
    Order002Execution.binding files host implementation authority
    ⟨"sft-mathematics-order-001-012-independent-python/1", "sha256:871783297853c6b01f73644fcd634e614ca2c480f8222526e53c43c8d23ec7aa"⟩

end SFT.MathematicsTranslation.Order002Native
