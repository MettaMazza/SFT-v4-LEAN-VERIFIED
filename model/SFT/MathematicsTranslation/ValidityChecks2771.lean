import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2771
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["strict_hierarchy", "levelRate", "localizedLevelRate", "sphericalCodeRate"] ["strict_hierarchy", "levelRate", "localizedLevelRate", "sphericalCodeRate"]),
  ("source-native-distinct", distinctIdentity "sha256:21f5c134e8d3e1433eed0ea06fe7b70cac85f887b67963efef80560382421a09" "sha256:a7d2aaa734763c0f1ce4fe1ebf23e726885939da92b3c7356c992f078dd6b178"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2771
