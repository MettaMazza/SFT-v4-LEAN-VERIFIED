import SFT.MathematicsTranslation.ReconstructionChecks
namespace SFT.MathematicsTranslation.ReconstructionChecks2760
open ReconstructionChecks
def checks : List (String × Bool) := [
  ("presentation-fields",fieldCoverage (["generators", "relators", "law", "finite-presentation", "not-sofic"] : List String) (["generators", "relators", "law", "finite-presentation", "not-sofic"] : List String)),
  ("contradiction",contradiction),
  ("finite-tests",successorTrace ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40] : List Int))]
end SFT.MathematicsTranslation.ReconstructionChecks2760
