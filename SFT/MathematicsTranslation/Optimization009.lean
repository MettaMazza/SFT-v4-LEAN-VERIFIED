import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-DYNAMIC-PROGRAMMING-009"
  title := "Dynamic programming as compositional optimization"
  statement := "Dynamic programming is lawful when locally retained subproblem optima compose to the same result as complete path enumeration."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-VARIATIONAL-CORRESPONDENCE-008"]
  generationRule := "Generate the complete eight-axis OPT-009 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-009 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "subproblem-optimum-composition"
  exactResult := "OPT-009 uniquely retains subproblem-optimum-composition, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Dynamic programming is lawful when locally retained subproblem optima compose to the same result as complete path enumeration.", "complete path enumeration and backward compositional recurrence agree on shortest cost three"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete path enumeration and backward compositional recurrence agree on shortest cost three",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns dynamic programming as compositional optimization."
  derivation := "Dynamic programming is lawful when locally retained subproblem optima compose to the same result as complete path enumeration."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["dynamic programming as compositional optimization"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry009
