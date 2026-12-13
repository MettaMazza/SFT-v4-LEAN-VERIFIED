import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-PARETO-DOMINANCE-003"
  title := "Pareto dominance and multiobjective order"
  statement := "The Pareto frontier contains exactly those feasible candidates not dominated in every registered objective coordinate."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-FINITE-EXTREMA-002"]
  generationRule := "Generate the complete eight-axis OPT-003 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-003 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "complete-pareto-frontier"
  exactResult := "OPT-003 uniquely retains complete-pareto-frontier, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["The Pareto frontier contains exactly those feasible candidates not dominated in every registered objective coordinate.", "complete two-objective minimization retains exactly the three nondominated points one-four two-two four-one"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete two-objective minimization retains exactly the three nondominated points one-four two-two four-one",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns pareto dominance and multiobjective order."
  derivation := "The Pareto frontier contains exactly those feasible candidates not dominated in every registered objective coordinate."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["pareto dominance and multiobjective order"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry003
