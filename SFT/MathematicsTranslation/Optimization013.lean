import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-FLOW-SCHEDULING-013"
  title := "Operations-research flow and scheduling"
  statement := "Flow and scheduling retain capacity, conservation, precedence and resource custody across every generated route or schedule."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-DECISION-LOSS-012"]
  generationRule := "Generate the complete eight-axis OPT-013 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-013 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "flow-schedule-conservation"
  exactResult := "OPT-013 uniquely retains flow-schedule-conservation, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Flow and scheduling retain capacity, conservation, precedence and resource custody across every generated route or schedule.", "the complete two-route network carries maximum flow three and the one-machine schedule has exact makespan three"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete two-route network carries maximum flow three and the one-machine schedule has exact makespan three",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns operations-research flow and scheduling."
  derivation := "Flow and scheduling retain capacity, conservation, precedence and resource custody across every generated route or schedule."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["operations-research flow and scheduling"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry013
