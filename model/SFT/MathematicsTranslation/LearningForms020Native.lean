import SFT.MathematicsTranslation.LearningForms020Execution
namespace SFT.MathematicsTranslation.LearningForms020Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  LearningExecution.beginExecution decode LearningForms020Execution.specification
    LearningForms020Execution.binding files host implementation authority
    ⟨"sft-classical-computation-learnx-001-026-independent-python/1", "sha256:c0740adbe44dcb74ae632777ff9bffd5d1c4e7bd6013f839ce6317db3df30677"⟩

end SFT.MathematicsTranslation.LearningForms020Native
