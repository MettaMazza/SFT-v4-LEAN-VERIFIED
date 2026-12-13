import SFT.MathematicsTranslation.ReconstructionChecks
namespace SFT.MathematicsTranslation.ReconstructionChecks2763
open ReconstructionChecks
def checks : List (String × Bool) := [
  ("positive-c",rationalTest (0,1) (1,4096) (fun x y => decide (x < y))),
  ("answer-product",productCount ([2, 3] : List Int) 6),
  ("repetition-successor",successorTrace ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64] : List Int))]
end SFT.MathematicsTranslation.ReconstructionChecks2763
