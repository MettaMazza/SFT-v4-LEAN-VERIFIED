import SFT.MathematicsTranslation.ComputationSemantics014Execution
namespace SFT.MathematicsTranslation.ComputationSemantics014Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SemanticsExecution.beginExecution decode ComputationSemantics014Execution.specification
    ComputationSemantics014Execution.binding files host implementation authority
    ⟨"sft-classical-computation-semx-001-025-independent-python/1", "sha256:201b7cd1670ef37f74a292e8e815dba6e7288548b8450e9144ae4b12eaedc407"⟩

end SFT.MathematicsTranslation.ComputationSemantics014Native
