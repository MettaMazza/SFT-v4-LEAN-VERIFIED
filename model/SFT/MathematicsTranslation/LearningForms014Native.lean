import SFT.MathematicsTranslation.LearningForms014Execution
namespace SFT.MathematicsTranslation.LearningForms014Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  LearningExecution.beginExecution decode LearningForms014Execution.specification
    LearningForms014Execution.binding files host implementation authority
    ⟨"sft-classical-computation-learnx-001-026-independent-python/1", "sha256:c0740adbe44dcb74ae632777ff9bffd5d1c4e7bd6013f839ce6317db3df30677"⟩

end SFT.MathematicsTranslation.LearningForms014Native
