import SFT.MathematicsTranslation.ComputationSemantics003Execution
namespace SFT.MathematicsTranslation.ComputationSemantics003Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SemanticsExecution.beginExecution decode ComputationSemantics003Execution.specification
    ComputationSemantics003Execution.binding files host implementation authority
    ⟨"sft-classical-computation-semx-001-025-independent-python/1", "sha256:201b7cd1670ef37f74a292e8e815dba6e7288548b8450e9144ae4b12eaedc407"⟩

end SFT.MathematicsTranslation.ComputationSemantics003Native
