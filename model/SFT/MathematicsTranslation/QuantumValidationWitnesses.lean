import SFT.MathematicsTranslation.QuantumValidationOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumValidationWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def counts : List Nat := [18,28,22,30,26,24,32,24,22,22]
def component (_ : List String) (i : Nat) :=
  (((counts++[counts.length,22+counts.sum]).drop (i-1)).head?).any fun actual =>
    ((counts++[10,270]).drop (i-1)).head? == some actual
end SFT.MathematicsTranslation.QuantumValidationWitnesses
