import SFT.MathematicsTranslation.ReconstructionChecks
namespace SFT.MathematicsTranslation.ReconstructionChecks2766
open ReconstructionChecks
def checks : List (String × Bool) := [
  ("k6-colourings",ramseySix),
  ("constant-positive",rationalTest (0,1) (1,6) (fun x y => decide (x < y))),
  ("colour-successor",successorTrace ([2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33] : List Int))]
end SFT.MathematicsTranslation.ReconstructionChecks2766
