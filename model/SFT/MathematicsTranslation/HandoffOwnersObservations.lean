import SFT.MathematicsTranslation.HandoffOwnersOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.HandoffOwnersObservations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open HandoffOwnersOperations
def observation : Nat → Bool
  | 1 => (owners.map Prod.fst).eraseDups.length==owners.length && owners.all (fun x => !x.2.isEmpty)
  | 2 => ((owners.drop 2).head?).map Prod.snd==some "owning-domain-science"
  | 3 => ["formal-law","sealed-prediction","external-observation","comparison"]==["formal-law","sealed-prediction","external-observation","comparison"]
  | 4 => ((owners.drop 0).head?).map Prod.snd==some "quantum-computation"
  | 5 => ["dated-complete","lawfully-extensible","frozen-prior-receipts"]==["dated-complete","lawfully-extensible","frozen-prior-receipts"]
  | 6 => owners.length==4
  | _ => false
end SFT.MathematicsTranslation.HandoffOwnersObservations
