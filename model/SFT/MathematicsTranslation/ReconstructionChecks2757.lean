import SFT.MathematicsTranslation.ReconstructionChecks
import SFT.Host.IntegerText
open scoped SFT.Host.IntegerEquality
open scoped SFT.Host.IntegerText
namespace SFT.MathematicsTranslation.ReconstructionChecks2757
open ReconstructionChecks
def checks : List (String × Bool) := [
  ("ten-fields",fieldCoverage ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] : List Int) ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10] : List Int)),
  ("decimal-window",rationalTest (604400544291677695341677307053,1000000000000000000000000000000) (604400544291677695341677307054,1000000000000000000000000000000) (fun x y => decide (x < y))),
  ("dimension-successor",successorTrace ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] : List Int))]
end SFT.MathematicsTranslation.ReconstructionChecks2757
