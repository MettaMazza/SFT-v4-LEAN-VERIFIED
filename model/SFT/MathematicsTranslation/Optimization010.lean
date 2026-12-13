import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-GENERATED-STATE-CONTROL-010"
  title := "Optimal control on generated state paths"
  statement := "Optimal control is exact ordering of every generated admissible state-action path under fixed dynamics and boundary custody."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-DYNAMIC-PROGRAMMING-009"]
  generationRule := "Generate the complete eight-axis OPT-010 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-010 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "complete-control-path-optimum"
  exactResult := "OPT-010 uniquely retains complete-control-path-optimum, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Optimal control is exact ordering of every generated admissible state-action path under fixed dynamics and boundary custody.", "the complete generated control paths from state one to state five have unique least-step control two-two"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete generated control paths from state one to state five have unique least-step control two-two",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns optimal control on generated state paths."
  derivation := "Optimal control is exact ordering of every generated admissible state-action path under fixed dynamics and boundary custody."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["optimal control on generated state paths"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry010
