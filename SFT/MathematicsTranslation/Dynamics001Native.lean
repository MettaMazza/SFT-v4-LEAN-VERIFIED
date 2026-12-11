import SFT.MathematicsTranslation.Dynamics001Execution
namespace SFT.MathematicsTranslation.Dynamics001Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  DynamicsExecution.beginExecution decode Dynamics001Execution.specification
    Dynamics001Execution.binding files host implementation authority
    ⟨"sft-mathematics-dyn-001-012-independent-python/1", "sha256:2307bae9c985eda7ba2d2a41c9fd3b4bc007bdce05dbc30a93516ad809904d1c"⟩

end SFT.MathematicsTranslation.Dynamics001Native
