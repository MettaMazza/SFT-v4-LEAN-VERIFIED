import SFT.MathematicsTranslation.Interface002Execution
namespace SFT.MathematicsTranslation.Interface002Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  InterfaceExecution.beginExecution decode Interface002Execution.specification
    Interface002Execution.binding files host implementation authority
    ⟨"sft-mathematics-xint-001-008-independent-python/1", "sha256:20012c97188e23c4845f5c181ec062716425cd0915c1d9ab7759a2fd692d7312"⟩

end SFT.MathematicsTranslation.Interface002Native
