import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2772
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["exists_finitelyPresented_nonsofic_group", "IsFinitelyPresented", "Sofic"] ["exists_finitelyPresented_nonsofic_group", "IsFinitelyPresented", "Sofic"]),
  ("source-native-distinct", distinctIdentity "sha256:42b87c8ce2c8b3b26250cc8ab09818851b112b8cdddaa6c0e38c2eb158ffc7e2" "sha256:e4d2f68427d12419eb1ff2198e07a43532aac0514921ab1d8a8dac85c8197479"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2772
