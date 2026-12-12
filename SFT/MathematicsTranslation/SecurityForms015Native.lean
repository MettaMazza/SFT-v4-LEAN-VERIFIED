import SFT.MathematicsTranslation.SecurityForms015Execution
namespace SFT.MathematicsTranslation.SecurityForms015Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  SecurityExecution.beginExecution decode SecurityForms015Execution.specification
    SecurityForms015Execution.binding files host implementation authority
    ⟨"sft-classical-computation-secx-001-025-independent-python/1", "sha256:7d6f4ebcc70b4afa8ffd8a6a1cffe1718e7d2ffdf8108065949d697e359afe8c"⟩

end SFT.MathematicsTranslation.SecurityForms015Native
