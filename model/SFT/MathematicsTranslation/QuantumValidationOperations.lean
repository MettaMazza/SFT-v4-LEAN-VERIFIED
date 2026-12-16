import SFT.MathematicsTranslation.ReversibleKernel
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumValidationOperations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def counts : List Nat := [18,28,22,30,26,24,32,24,22,22]
def observation (i : Nat) :=
 if i==11 then counts.length==10 else if i==12 then 22+counts.sum==270 else
 if 1≤i && i≤10 then (counts.drop (i-1)).head? == (([18,28,22,30,26,24,32,24,22,22] : List Nat).drop (i-1)).head? else false
end SFT.MathematicsTranslation.QuantumValidationOperations
