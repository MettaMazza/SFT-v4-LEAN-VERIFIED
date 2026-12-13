import SFT.MathematicsTranslation.InformationHandoff006Execution
namespace SFT.MathematicsTranslation.InformationHandoff006Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  InformationHandoffExecution.beginExecution decode InformationHandoff006Execution.specification
    InformationHandoff006Execution.binding files host implementation authority
    ⟨"sft-information-science-hand-001-006-independent-python/1", "sha256:59edf358becca2aa3a8a19398d32cf267d99420ab2441ce5d6ebbc629a9f5073"⟩

end SFT.MathematicsTranslation.InformationHandoff006Native
