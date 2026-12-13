import SFT.MathematicsTranslation.QuantumValidationForms004Execution
namespace SFT.MathematicsTranslation.QuantumValidationForms004Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  QuantumValidationExecution.beginExecution decode QuantumValidationForms004Execution.specification
    QuantumValidationForms004Execution.binding files host implementation authority
    ⟨"sft-quantum-computation-valid-001-012-independent-python/2", "sha256:954e25b97cce44a272e3aad5929024c3936ab783fdc89b9830f854630e0c774a"⟩

end SFT.MathematicsTranslation.QuantumValidationForms004Native
