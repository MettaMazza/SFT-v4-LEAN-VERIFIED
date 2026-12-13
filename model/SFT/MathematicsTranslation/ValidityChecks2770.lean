import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2770
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["binaryRate_lt_mrrw", "binaryRate", "mrrwRate", "limsup"] ["binaryRate_lt_mrrw", "binaryRate", "mrrwRate", "limsup"]),
  ("source-native-distinct", distinctIdentity "sha256:0e699f151c4e1490a6ea851dd06093da1cd2ab78d1290bed1f9c5cd420ab3b7e" "sha256:9978972640fa24a9542a475f9b2798312b23335611eafaabc6b52b67ca5edc6e"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2770
