import SFT.MathematicsTranslation.Validation006Execution
namespace SFT.MathematicsTranslation.Validation006Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ValidationExecution.beginExecution decode Validation006Execution.specification
    Validation006Execution.binding files host implementation authority
    ⟨"sft-mathematics-valid-001-012-independent-python/1", "sha256:a64372d1efa018f53125c357c6d3f6ba8bdb6f851dd6893b6ed5df1737e67fa0"⟩

end SFT.MathematicsTranslation.Validation006Native
