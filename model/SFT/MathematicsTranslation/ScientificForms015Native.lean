import SFT.MathematicsTranslation.ScientificForms015Execution
namespace SFT.MathematicsTranslation.ScientificForms015Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ScientificExecution.beginExecution decode ScientificForms015Execution.specification
    ScientificForms015Execution.binding files host implementation authority
    ⟨"sft-classical-computation-scix-001-025-independent-python/1", "sha256:29674c26dbdb34d8f35470b6c848411d8475d527a60899fa7678e7b3084ffa1c"⟩

end SFT.MathematicsTranslation.ScientificForms015Native
