import SFT.MathematicsTranslation.ScientificForms018Execution
namespace SFT.MathematicsTranslation.ScientificForms018Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ScientificExecution.beginExecution decode ScientificForms018Execution.specification
    ScientificForms018Execution.binding files host implementation authority
    ⟨"sft-classical-computation-scix-001-025-independent-python/1", "sha256:29674c26dbdb34d8f35470b6c848411d8475d527a60899fa7678e7b3084ffa1c"⟩

end SFT.MathematicsTranslation.ScientificForms018Native
