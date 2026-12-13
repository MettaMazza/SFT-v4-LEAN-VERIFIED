import SFT.MathematicsTranslation.RelationalSupport009Execution
namespace SFT.MathematicsTranslation.RelationalSupport009Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  RelationalSupportExecution.beginExecution decode RelationalSupport009Execution.specification
    RelationalSupport009Execution.binding files host implementation authority
    ⟨"sft-information-science-rel-001-014-independent-python/1", "sha256:84dc4959da3d69a978e3fe2339fe630f71ee779af14f5cc20fbdec9bc13b7d1c"⟩

end SFT.MathematicsTranslation.RelationalSupport009Native
