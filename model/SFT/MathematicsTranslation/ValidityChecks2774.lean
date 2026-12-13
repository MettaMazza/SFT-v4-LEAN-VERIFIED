import SFT.MathematicsTranslation.ValidityChecks
namespace SFT.MathematicsTranslation.ValidityChecks2774
open ValidityChecks
def checks : List (String × Bool) := [
  ("source-axiom-vector", exactList ["propext", "Classical.choice", "Quot.sound"] ["propext", "Classical.choice", "Quot.sound"]),
  ("axiom-zero-nonzero-contradiction", zeroNonzero 0 3),
  ("source-token-coverage", tokenCoverage ["permanent_rational_formula_logarithmic_lower_bound", "RationalFormula", "FractionRing", "Real.logb"] ["permanent_rational_formula_logarithmic_lower_bound", "RationalFormula", "FractionRing", "Real.logb"]),
  ("source-native-distinct", distinctIdentity "sha256:504b394627a623c0efeb8c2c73e6d9fab79502c10e2b6494768c410eadb881f4" "sha256:61273f9aa8700e823c194f648718038e1854aa9caf29bfc886e9376781cf9396"),
  ("nontransfer-flags", allFalse [false, false])]
end SFT.MathematicsTranslation.ValidityChecks2774
