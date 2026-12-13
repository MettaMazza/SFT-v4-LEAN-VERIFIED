import SFT.MathematicsTranslation.ReconstructionChecks
namespace SFT.MathematicsTranslation.ReconstructionChecks2765
open ReconstructionChecks
def checks : List (String × Bool) := [
  ("factorials",factorialTable [1, 2, 3, 4, 5, 6, 7, 8]),
  ("body-fields",fieldCoverage (["convex", "compact", "interior", "centered", "unique-lattice-point"] : List String) (["convex", "compact", "interior", "centered", "unique-lattice-point"] : List String)),
  ("dimension-successor",successorTrace ([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32] : List Int))]
end SFT.MathematicsTranslation.ReconstructionChecks2765
