import SFT.MathematicsTranslation.QuantumValidationForms008Execution
namespace SFT.MathematicsTranslation.QuantumValidationForms008Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumValidationExecution.beginExecution decode QuantumValidationForms008Execution.specification
    QuantumValidationForms008Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-valid-001-012-independent-python/2", "sha256:954e25b97cce44a272e3aad5929024c3936ab783fdc89b9830f854630e0c774a"⟩

end SFT.MathematicsTranslation.QuantumValidationForms008Native
