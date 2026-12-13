import SFT.MathematicsTranslation.ComputationSemantics022Execution
namespace SFT.MathematicsTranslation.ComputationSemantics022Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SemanticsExecution.beginExecution decode ComputationSemantics022Execution.specification
    ComputationSemantics022Execution.binding files host implementation authority
    ⟨"sft-classical-computation-semx-001-025-independent-python/1", "sha256:201b7cd1670ef37f74a292e8e815dba6e7288548b8450e9144ae4b12eaedc407"⟩

end SFT.MathematicsTranslation.ComputationSemantics022Native
