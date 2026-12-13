import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2769
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["SharpFullCohnElkiesManuscriptConclusions", "Tendsto", "Real.pi", "Real.exp", "atTop"] ["SharpFullCohnElkiesManuscriptConclusions", "Tendsto", "Real.pi", "Real.exp", "atTop"]),
  ("source-native-distinct", distinctIdentity "sha256:c353ab9ee35ae4d58e8a66325200304d0eeef96eab9f4282d6afbf3e9c0ce70a" "sha256:2decaf3413770a4bd4e349037fa8d5c6364d27d1961bf5d33ad16a414bfd17c0"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2769
