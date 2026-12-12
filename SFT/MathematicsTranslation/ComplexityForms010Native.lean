import SFT.MathematicsTranslation.ComplexityForms010Execution
namespace SFT.MathematicsTranslation.ComplexityForms010Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ComplexityExecution.beginExecution decode ComplexityForms010Execution.specification
    ComplexityForms010Execution.binding files host implementation authority
    ⟨"sft-classical-computation-cplxx-001-033-independent-python/1", "sha256:11eee89779db64305b6ab24d37614c81d2ccaf230db16f664a9e435b4141a773"⟩

end SFT.MathematicsTranslation.ComplexityForms010Native
