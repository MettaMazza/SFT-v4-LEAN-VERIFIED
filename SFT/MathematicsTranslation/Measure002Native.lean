import SFT.MathematicsTranslation.Measure002Execution
namespace SFT.MathematicsTranslation.Measure002Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  MeasureExecution.beginExecution decode Measure002Execution.specification
    Measure002Execution.binding files host implementation authority
    ⟨"sft-mathematics-meas-001-010-independent-python/1", "sha256:095966f17a96273738d814342e7ff18174a3bf6e73d44a3744e4a5f5a3ade748"⟩

end SFT.MathematicsTranslation.Measure002Native
