import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry014
def observed : Bool := observation 14
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-ROBUST-BOUNDED-UNCERTAINTY-014"
  title := "Robust optimization under bounded uncertainty"
  statement := "Robust optimization orders each candidate by its complete declared scenario family, with no hidden distribution or fitted uncertainty radius."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-FLOW-SCHEDULING-013"]
  generationRule := "Generate the complete eight-axis OPT-014 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-014 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "complete-worst-case-scenario-order"
  exactResult := "OPT-014 uniquely retains complete-worst-case-scenario-order, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Robust optimization orders each candidate by its complete declared scenario family, with no hidden distribution or fitted uncertainty radius.", "complete bounded-scenario enumeration uniquely selects action B with least worst-case loss four"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete bounded-scenario enumeration uniquely selects action B with least worst-case loss four",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns robust optimization under bounded uncertainty."
  derivation := "Robust optimization orders each candidate by its complete declared scenario family, with no hidden distribution or fitted uncertainty radius."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["robust optimization under bounded uncertainty"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry014
