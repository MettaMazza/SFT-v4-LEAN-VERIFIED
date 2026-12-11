import SFT.MathematicsTranslation.Topology009Execution
namespace SFT.MathematicsTranslation.Topology009Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  TopologyExecution.beginExecution decode Topology009Execution.specification
    Topology009Execution.binding files host implementation authority
    ⟨"sft-mathematics-topo-001-014-independent-python/1", "sha256:b6b5f70aa6e41f094a96af197b3f1932d4a738f203352cf7e5bd6d9ccf4a14b8"⟩

end SFT.MathematicsTranslation.Topology009Native
