import SFT.MathematicsTranslation.DistributedForms008Execution
namespace SFT.MathematicsTranslation.DistributedForms008Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  DistributedExecution.beginExecution decode DistributedForms008Execution.specification
    DistributedForms008Execution.binding files host implementation authority
    ⟨"sft-classical-computation-distx-001-026-independent-python/1", "sha256:e45bd5140887e6c6beb1659af71e184bfb11c008fd25aa9bc1f28fa8ed05c3f5"⟩

end SFT.MathematicsTranslation.DistributedForms008Native
