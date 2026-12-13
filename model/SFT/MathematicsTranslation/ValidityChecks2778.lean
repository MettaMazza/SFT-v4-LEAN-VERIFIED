import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2778
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["erdos_problem_183_explicit", "triangleRamseyNumber", "Real.exp", "Tendsto"] ["erdos_problem_183_explicit", "triangleRamseyNumber", "Real.exp", "Tendsto"]),
  ("source-native-distinct", distinctIdentity "sha256:054002dbd4c006bd494822308daff8403f3647e62c378874e297e80fed0568ac" "sha256:e8aba726cc309dd6702838ff1cc0351c6a8c4f74fc54e927d199cb9c0879450b"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2778
