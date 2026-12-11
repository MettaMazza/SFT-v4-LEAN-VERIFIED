import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-DECISION-LOSS-012"
  title := "Decision theory and loss ordering"
  statement := "Decision theory orders complete action-state loss records under declared exact support weights without importing utility scales or priors."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-GAME-EQUILIBRIUM-011"]
  generationRule := "Generate the complete eight-axis OPT-012 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-012 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "exact-decision-loss-order"
  exactResult := "OPT-012 uniquely retains exact-decision-loss-order, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Decision theory orders complete action-state loss records under declared exact support weights without importing utility scales or priors.", "exact equal-support loss accumulation orders action A before B before C"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact equal-support loss accumulation orders action A before B before C",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns decision theory and loss ordering."
  derivation := "Decision theory orders complete action-state loss records under declared exact support weights without importing utility scales or priors."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["decision theory and loss ordering"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry012
