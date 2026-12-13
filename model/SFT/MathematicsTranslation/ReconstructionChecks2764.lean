import SFT.MathematicsTranslation.ReconstructionChecks
open scoped SFT.Host.IntegerEquality
namespace SFT.MathematicsTranslation.ReconstructionChecks2764
open ReconstructionChecks
def checks : List (String × Bool) := [
  ("bit-roundtrip",wordRoundtrip 6),
  ("factor",(400 : Int) == 400),
  ("reduction-fields",fieldCoverage (["map", "polynomial_time", "completeness", "soundness"] : List String) (["map", "polynomial_time", "completeness", "soundness"] : List String))]
end SFT.MathematicsTranslation.ReconstructionChecks2764
