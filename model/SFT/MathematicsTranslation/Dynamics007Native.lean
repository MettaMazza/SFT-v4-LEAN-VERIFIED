import SFT.MathematicsTranslation.Dynamics007Execution
namespace SFT.MathematicsTranslation.Dynamics007Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  DynamicsExecution.beginExecution decode Dynamics007Execution.specification
    Dynamics007Execution.binding files host implementation authority
    ⟨"sft-mathematics-dyn-001-012-independent-python/1", "sha256:2307bae9c985eda7ba2d2a41c9fd3b4bc007bdce05dbc30a93516ad809904d1c"⟩

end SFT.MathematicsTranslation.Dynamics007Native
