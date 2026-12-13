import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2776
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["gapCVP400IsNPHard", "IsNPHardPromise", "PromiseReduction", "gapFactor400"] ["gapCVP400IsNPHard", "IsNPHardPromise", "PromiseReduction", "gapFactor400"]),
  ("source-native-distinct", distinctIdentity "sha256:af529fb1024f621e8ce7cd1a0af768007cb4a5a3039601b730699cc192810dda" "sha256:4aa13c6d59f53502969fe62d158a17ebab38c05e54e3cee8938cda4969b40590"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2776
