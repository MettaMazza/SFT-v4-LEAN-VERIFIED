import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2780
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["twoDegenerateExtremalCounterexample", "IsTwoDegenerate", "extremalNumber", "atTop"] ["twoDegenerateExtremalCounterexample", "IsTwoDegenerate", "extremalNumber", "atTop"]),
  ("source-native-distinct", distinctIdentity "sha256:b2a6eb15be12548b5195eb3d8611453052598bbc71c2b3951224a1c550de6243" "sha256:3a0fa5c7d1ad4a2830bf82cdd98d3a5ac957f64858d0a6108ebc0872471c8c71"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2780
