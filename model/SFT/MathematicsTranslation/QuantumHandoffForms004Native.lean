import SFT.MathematicsTranslation.QuantumHandoffForms004Execution
namespace SFT.MathematicsTranslation.QuantumHandoffForms004Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumHandoffExecution.beginExecution decode QuantumHandoffForms004Execution.specification
    QuantumHandoffForms004Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-hand-001-006-independent-python/1", "sha256:4758092639c0a90a8c9e0b79c26af9527ed3632765fb66773bbf15683de5a6a4"⟩

end SFT.MathematicsTranslation.QuantumHandoffForms004Native
