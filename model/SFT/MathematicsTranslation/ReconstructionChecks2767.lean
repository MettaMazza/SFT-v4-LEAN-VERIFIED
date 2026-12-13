import SFT.MathematicsTranslation.ReconstructionChecks
import SFT.Host.IntegerText
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.IntegerText
namespace SFT.MathematicsTranslation.ReconstructionChecks2767
open ReconstructionChecks
def checks : List (String × Bool) := [
  ("exponent-identity",rationalTest (21,16) (63,48) (· == ·)),
  ("gap-positive",rationalTest (0,1) (1,48) (fun x y => decide (x < y))),
  ("family-fields",fieldCoverage ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11] : List Int) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11] : List Int))]
end SFT.MathematicsTranslation.ReconstructionChecks2767
