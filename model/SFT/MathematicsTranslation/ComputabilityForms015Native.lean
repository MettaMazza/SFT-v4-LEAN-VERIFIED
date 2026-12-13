import SFT.MathematicsTranslation.ComputabilityForms015Execution
namespace SFT.MathematicsTranslation.ComputabilityForms015Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ComputabilityExecution.beginExecution decode ComputabilityForms015Execution.specification
    ComputabilityForms015Execution.binding files host implementation authority
    ⟨"sft-classical-computation-cblx-001-021-independent-python/1", "sha256:5d90ece0c089f0e988e580b97664eb4fdc32993946977032d83065ee8e3b252d"⟩

end SFT.MathematicsTranslation.ComputabilityForms015Native
