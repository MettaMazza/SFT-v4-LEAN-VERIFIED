import SFT.MathematicsTranslation.FiniteSources009Execution
namespace SFT.MathematicsTranslation.FiniteSources009Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  FiniteSourcesExecution.beginExecution decode FiniteSources009Execution.specification
    FiniteSources009Execution.binding files host implementation authority
    ⟨"sft-information-science-source-001-014-independent-python/1", "sha256:820989e83c85c81aef3c274ff26d6fba8b2417aa4e7e1ed4dae2eec164364126"⟩

end SFT.MathematicsTranslation.FiniteSources009Native
