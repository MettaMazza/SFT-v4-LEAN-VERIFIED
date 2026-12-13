import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2775
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["distributionUniformExponential", "DensityMatrix", "entangledValue", "Real.exp"] ["distributionUniformExponential", "DensityMatrix", "entangledValue", "Real.exp"]),
  ("source-native-distinct", distinctIdentity "sha256:e1ca138a8fe3c416006507b42a87ef49dfc39ff2889a41a8bd08340bcc1c3826" "sha256:d55506194399004f7fea6a6f00329e0520832ac010c81a81fd4d36b6307a76f4"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2775
