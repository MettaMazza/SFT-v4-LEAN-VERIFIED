import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2773
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["exists_infinite_pairwise_nonisomorphic_propertyT_icc_groups_with_isomorphic_factors", "IsICC", "TracialGroupFactorsIsomorphic"] ["exists_infinite_pairwise_nonisomorphic_propertyT_icc_groups_with_isomorphic_factors", "IsICC", "TracialGroupFactorsIsomorphic"]),
  ("source-native-distinct", distinctIdentity "sha256:2a9d7e3218fc81a3a32459cf4aa08d1eb6b0e3f221c5d12b99102f32549bfe2f" "sha256:f38f4a7e2912c82e7917c51e2151610668707c2ebc587ce70f2ae0e72708ac27"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2773
