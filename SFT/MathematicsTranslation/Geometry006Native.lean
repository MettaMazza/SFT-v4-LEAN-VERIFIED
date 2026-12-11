import SFT.MathematicsTranslation.Geometry006Execution
namespace SFT.MathematicsTranslation.Geometry006Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  GeometryExecution.beginExecution decode Geometry006Execution.specification
    Geometry006Execution.binding files host implementation authority
    ⟨"sft-mathematics-geom-001-016-independent-python/1", "sha256:85b57ba93a17faa618f62e9802df5ddab520fd5029d3e5816e2be2bace3d6465"⟩

end SFT.MathematicsTranslation.Geometry006Native
