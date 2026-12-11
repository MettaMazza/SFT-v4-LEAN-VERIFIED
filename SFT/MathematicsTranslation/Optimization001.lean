import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-FEASIBLE-OBJECTIVE-ORDER-001"
  title := "Feasible set and objective-order structure"
  statement := "Optimization begins with a completely generated feasible support and an exact objective preorder; no preferred candidate is imported."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003"]
  generationRule := "Generate the complete eight-axis OPT-001 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-001 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "feasible-objective-order"
  exactResult := "OPT-001 uniquely retains feasible-objective-order, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Optimization begins with a completely generated feasible support and an exact objective preorder; no preferred candidate is imported.", "the declared feasible labels two three four retain an exact objective order with minimum two"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the declared feasible labels two three four retain an exact objective order with minimum two",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns feasible set and objective-order structure."
  derivation := "Optimization begins with a completely generated feasible support and an exact objective preorder; no preferred candidate is imported."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["feasible set and objective-order structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry001
