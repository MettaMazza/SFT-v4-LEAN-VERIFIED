import SFT.MathematicsTranslation.ComputationHandoff001Execution
namespace SFT.MathematicsTranslation.ComputationHandoff001Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  HandoffOwnersExecution.beginExecution decode ComputationHandoff001Execution.specification
    ComputationHandoff001Execution.binding files host implementation authority
    ⟨"sft-classical-computation-hand-001-025-independent-python/1", "sha256:5463cf22bd991837912a99c38ad38c24fd06eaf5a9eaa3d409f6159241660ea4"⟩

end SFT.MathematicsTranslation.ComputationHandoff001Native
