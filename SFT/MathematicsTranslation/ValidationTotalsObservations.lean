import SFT.MathematicsTranslation.ValidationTotalsOperations
namespace SFT.MathematicsTranslation.ValidationTotalsObservations
open ValidationTotalsOperations
def observation : Nat → Bool
  | 1 => families[0]? == some ("FORMX", 22, 5632, 88)
  | 2 => families[1]? == some ("CBLX", 21, 5376, 84)
  | 3 => families[2]? == some ("CPLXX", 33, 8448, 132)
  | 4 => families[3]? == some ("ALGX", 31, 7936, 124)
  | 5 => families[4]? == some ("SEMX", 25, 6400, 100)
  | 6 => families[5]? == some ("DISTX", 26, 6656, 104)
  | 7 => families[6]? == some ("SECX", 25, 6400, 100)
  | 8 => families[7]? == some ("LEARNX", 26, 6656, 104)
  | 9 => families[8]? == some ("SCIX", 25, 6400, 100)
  | 10 => (((families.drop 1).take 2).map (·.2.1)).sum==54
  | 11 => families.all fun (_,n,_,c) => n*4==c
  | 12 => (families.map (·.2.1)).sum==234 && (families.map (·.2.2.1)).sum==59904 && (families.map (·.2.2.2)).sum==936
  | _ => false
end SFT.MathematicsTranslation.ValidationTotalsObservations
