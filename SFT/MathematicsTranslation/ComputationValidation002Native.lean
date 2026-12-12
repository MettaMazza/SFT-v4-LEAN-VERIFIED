import SFT.MathematicsTranslation.ComputationValidation002Execution
namespace SFT.MathematicsTranslation.ComputationValidation002Native

def beginExecution (decode : ByteArray → Except String SFT.Host.Canonical.Value)
    (files : List SFT.Chemistry.ValidationVectorV2Source.File)
    (host implementation : String) (authority : List String) :=
  ValidationTotalsExecution.beginExecution decode ComputationValidation002Execution.specification
    ComputationValidation002Execution.binding files host implementation authority
    ⟨"sft-classical-computation-valid-001-025-independent-python/1", "sha256:101ed366fcbc360634847e6f724d88f61824020203ce10dda10ab5aca85eb3e0"⟩

end SFT.MathematicsTranslation.ComputationValidation002Native
