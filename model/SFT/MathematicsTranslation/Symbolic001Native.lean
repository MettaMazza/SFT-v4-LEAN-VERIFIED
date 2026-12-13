import SFT.MathematicsTranslation.Symbolic001Execution
namespace SFT.MathematicsTranslation.Symbolic001Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SymbolicExecution.beginExecution decode Symbolic001Execution.specification
    Symbolic001Execution.binding files host implementation authority
    ⟨"sft-mathematics-symb-001-010-independent-python/1", "sha256:326b5f1c8c8c1e3b43140c131f8918c9a3005735b1609267de87330493cdbf32"⟩

end SFT.MathematicsTranslation.Symbolic001Native
