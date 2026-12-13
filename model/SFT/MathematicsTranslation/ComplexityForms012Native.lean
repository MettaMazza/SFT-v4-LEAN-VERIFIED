import SFT.MathematicsTranslation.ComplexityForms012Execution
namespace SFT.MathematicsTranslation.ComplexityForms012Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ComplexityExecution.beginExecution decode ComplexityForms012Execution.specification
    ComplexityForms012Execution.binding files host implementation authority
    ⟨"sft-classical-computation-cplxx-001-033-independent-python/1", "sha256:11eee89779db64305b6ab24d37614c81d2ccaf230db16f664a9e435b4141a773"⟩

end SFT.MathematicsTranslation.ComplexityForms012Native
