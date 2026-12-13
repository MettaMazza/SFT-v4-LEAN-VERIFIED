import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2779
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["quantitativeCompactnessCounterexample", "UniformMemberLower", "IsCompactFamily", "atTop"] ["quantitativeCompactnessCounterexample", "UniformMemberLower", "IsCompactFamily", "atTop"]),
  ("source-native-distinct", distinctIdentity "sha256:493dd45eca5bf57c39eb8983ba85518824a7c5ef270c99e85a7c3bb48c778f28" "sha256:8457196c58c9aa268b99acfd6d2c7d769a26e56165ff27d6a25cfc479a558fee"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2779
