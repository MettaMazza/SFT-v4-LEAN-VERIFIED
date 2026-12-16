import SFT.MathematicsTranslation.ValidationTotalsOperations
import SFT.Host.ListIteration
import SFT.Host.Text
namespace SFT.MathematicsTranslation.ValidationTotalsObservations
open scoped SFT.Host.ListIteration
set_option backward.match.sparseCases false
local instance : Append String := ⟨SFT.Host.Text.append⟩
open ValidationTotalsOperations
def observation : Nat → Bool
  | 1 => (families.drop 0).head? == some ("FORMX", 22, 5632, 88)
  | 2 => (families.drop 1).head? == some ("CBLX", 21, 5376, 84)
  | 3 => (families.drop 2).head? == some ("CPLXX", 33, 8448, 132)
  | 4 => (families.drop 3).head? == some ("ALGX", 31, 7936, 124)
  | 5 => (families.drop 4).head? == some ("SEMX", 25, 6400, 100)
  | 6 => (families.drop 5).head? == some ("DISTX", 26, 6656, 104)
  | 7 => (families.drop 6).head? == some ("SECX", 25, 6400, 100)
  | 8 => (families.drop 7).head? == some ("LEARNX", 26, 6656, 104)
  | 9 => (families.drop 8).head? == some ("SCIX", 25, 6400, 100)
  | 10 => (((families.drop 1).take 2).map (·.2.1)).sum==54
  | 11 => families.all fun (_,n,_,c) => n*4==c
  | 12 => (families.map (·.2.1)).sum==234 && (families.map (·.2.2.1)).sum==59904 && (families.map (·.2.2.2)).sum==936
  | _ => false
end SFT.MathematicsTranslation.ValidationTotalsObservations
