import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2777
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["ehrhart_volume_inequality_for_sets", "normalizedVolume", "barycenter", "interiorLatticePoints"] ["ehrhart_volume_inequality_for_sets", "normalizedVolume", "barycenter", "interiorLatticePoints"]),
  ("source-native-distinct", distinctIdentity "sha256:4288bd0a526e42912346ce0f4f275a2bac6c0d7b1fda31a2343bf5f0529388ea" "sha256:11c0c3c91aa603361eda11ed05fc033334f84a152f59b9e60e649ab152b6e13f"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2777
