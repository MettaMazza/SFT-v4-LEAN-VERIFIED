import SFT.MathematicsTranslation.Symbolic006Execution
namespace SFT.MathematicsTranslation.Symbolic006Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SymbolicExecution.beginExecution decode Symbolic006Execution.specification
    Symbolic006Execution.binding files host implementation authority
    ⟨"sft-mathematics-symb-001-010-independent-python/1", "sha256:326b5f1c8c8c1e3b43140c131f8918c9a3005735b1609267de87330493cdbf32"⟩

end SFT.MathematicsTranslation.Symbolic006Native
