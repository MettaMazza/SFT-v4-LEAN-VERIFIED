import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-FINITE-EXTREMA-002"
  title := "Exact minimum and maximum on finite support"
  statement := "Finite extrema are the objective-equivalent classes surviving complete comparison across every feasible candidate."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-FEASIBLE-OBJECTIVE-ORDER-001"]
  generationRule := "Generate the complete eight-axis OPT-002 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-002 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "complete-finite-extrema"
  exactResult := "OPT-002 uniquely retains complete-finite-extrema, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Finite extrema are the objective-equivalent classes surviving complete comparison across every feasible candidate.", "complete enumeration of values four one three two gives exact minimum one and maximum four"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete enumeration of values four one three two gives exact minimum one and maximum four",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact minimum and maximum on finite support."
  derivation := "Finite extrema are the objective-equivalent classes surviving complete comparison across every feasible candidate."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["exact minimum and maximum on finite support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry002
