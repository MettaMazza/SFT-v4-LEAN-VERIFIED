import SFT.MathematicsTranslation.FormalComputation018Execution
namespace SFT.MathematicsTranslation.FormalComputation018Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  FormalMachineExecution.beginExecution decode FormalComputation018Execution.specification
    FormalComputation018Execution.binding files host implementation authority
    ⟨"sft-classical-computation-formx-001-022-independent-python/1", "sha256:1598b3c44a4bfd83f98db696bd8f10ec0347e5527364d39d42b67ceb651c2e8e"⟩

end SFT.MathematicsTranslation.FormalComputation018Native
