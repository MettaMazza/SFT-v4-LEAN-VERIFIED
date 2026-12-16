import SFT.MathematicsTranslation.QuantumHandoffOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.QuantumHandoffWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
def component (_ : List String) (i : Nat) :=
 let t:List Nat:=[1,2,2,2,3,6]
 (t.drop (i-1)).head?.any fun a => (t.drop (i-1)).head? == some a
end SFT.MathematicsTranslation.QuantumHandoffWitnesses
