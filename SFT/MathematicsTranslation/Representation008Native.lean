import SFT.MathematicsTranslation.Representation008Execution
namespace SFT.MathematicsTranslation.Representation008Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  RepresentationExecution.beginExecution decode Representation008Execution.specification
    Representation008Execution.binding files host implementation authority
    ⟨"sft-information-science-symrep-001-014-independent-python/1", "sha256:5ff6fa7a186fd3666a9475812a8f6705f5f600bdfee065ae6c6a2f90b5e41791"⟩

end SFT.MathematicsTranslation.Representation008Native
