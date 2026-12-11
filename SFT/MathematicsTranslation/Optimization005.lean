import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-INTEGER-COMBINATORIAL-005"
  title := "Integer and combinatorial optimization"
  statement := "Integer and combinatorial optimization is complete exact enumeration or a separately certified structure-preserving reduction over discrete feasible forms."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-LINEAR-PROGRAM-004"]
  generationRule := "Generate the complete eight-axis OPT-005 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-005 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "complete-discrete-feasible-search"
  exactResult := "OPT-005 uniquely retains complete-discrete-feasible-search, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Integer and combinatorial optimization is complete exact enumeration or a separately certified structure-preserving reduction over discrete feasible forms.", "complete knapsack subset enumeration under weight three uniquely selects the first two items with value five"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete knapsack subset enumeration under weight three uniquely selects the first two items with value five",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns integer and combinatorial optimization."
  derivation := "Integer and combinatorial optimization is complete exact enumeration or a separately certified structure-preserving reduction over discrete feasible forms."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["integer and combinatorial optimization"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry005
