import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry016
def observed : Bool := observation 16
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-INFEASIBLE-UNBOUNDED-BOUNDARY-016"
  title := "Infeasibility and unboundedness boundaries"
  statement := "Infeasibility requires elimination of every feasible candidate; unboundedness requires a successor construction exceeding every supplied finite bound."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-APPROXIMATION-GAP-015"]
  generationRule := "Generate the complete eight-axis OPT-016 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-016 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "complete-infeasible-or-successor-unbounded-certificate"
  exactResult := "OPT-016 uniquely retains complete-infeasible-or-successor-unbounded-certificate, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Infeasibility requires elimination of every feasible candidate; unboundedness requires a successor construction exceeding every supplied finite bound.", "opposed bounds at-most-two and at-least-three have no positive feasible label while every supplied bound is exceeded by its successor"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","opposed bounds at-most-two and at-least-three have no positive feasible label while every supplied bound is exceeded by its successor",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns infeasibility and unboundedness boundaries."
  derivation := "Infeasibility requires elimination of every feasible candidate; unboundedness requires a successor construction exceeding every supplied finite bound."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["infeasibility and unboundedness boundaries"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry016
