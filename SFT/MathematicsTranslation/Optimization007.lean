import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-DUAL-CERTIFICATE-007"
  title := "Duality and certificate structure"
  statement := "A dual certificate is an independently checkable exact bound matching a feasible primal value; equality closes optimality."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-CONVEX-CORRESPONDENCE-006"]
  generationRule := "Generate the complete eight-axis OPT-007 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-007 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "matching-primal-dual-certificate"
  exactResult := "OPT-007 uniquely retains matching-primal-dual-certificate, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["A dual certificate is an independently checkable exact bound matching a feasible primal value; equality closes optimality.", "the finite linear primal optimum four equals the complete dual certificate minimum four"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the finite linear primal optimum four equals the complete dual certificate minimum four",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns duality and certificate structure."
  derivation := "A dual certificate is an independently checkable exact bound matching a feasible primal value; equality closes optimality."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["duality and certificate structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry007
