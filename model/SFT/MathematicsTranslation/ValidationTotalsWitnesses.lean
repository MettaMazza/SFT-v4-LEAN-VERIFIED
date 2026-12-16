import SFT.MathematicsTranslation.ValidationTotalsOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ValidationTotalsWitnesses
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open ValidationTotalsOperations
def component (i : Nat) :=
  if i≤9 then ((counts.drop (if i==0 then counts.length-1 else i-1)).head?).any fun (n,g,c) => n*256==g && n*4==c
  else if i==10 then (counts.drop (1)).head!.1+(counts.drop (2)).head!.1==54
  else if i==11 then counts.all fun (n,_,c) => n*4==c
  else i==12 && (counts.map Prod.fst).sum==234 && (counts.map (·.2.1)).sum==59904 && (counts.map (·.2.2)).sum==936
end SFT.MathematicsTranslation.ValidationTotalsWitnesses
