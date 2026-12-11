import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-GAME-EQUILIBRIUM-011"
  title := "Game equilibrium finite correspondence"
  statement := "A finite game equilibrium is a complete action profile whose every unilateral alternative fails to improve the acting participant's exact order."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-GENERATED-STATE-CONTROL-010"]
  generationRule := "Generate the complete eight-axis OPT-011 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-011 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "mutual-best-response-census"
  exactResult := "OPT-011 uniquely retains mutual-best-response-census, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["A finite game equilibrium is a complete action profile whose every unilateral alternative fails to improve the acting participant's exact order.", "complete best-response enumeration of the two-action game has unique mutual equilibrium at the second-second action"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete best-response enumeration of the two-action game has unique mutual equilibrium at the second-second action",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns game equilibrium finite correspondence."
  derivation := "A finite game equilibrium is a complete action profile whose every unilateral alternative fails to improve the acting participant's exact order."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["game equilibrium finite correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry011
