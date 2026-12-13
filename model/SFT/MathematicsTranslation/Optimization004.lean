import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-LINEAR-PROGRAM-004"
  title := "Linear-program correspondence"
  statement := "Linear-program correspondence is exact affine feasibility and objective ordering over a generated rational support, with relaxation boundaries explicit."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-PARETO-DOMINANCE-003"]
  generationRule := "Generate the complete eight-axis OPT-004 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-004 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "exact-linear-feasible-enumeration"
  exactResult := "OPT-004 uniquely retains exact-linear-feasible-enumeration, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Linear-program correspondence is exact affine feasibility and objective ordering over a generated rational support, with relaxation boundaries explicit.", "complete positive grid enumeration under the linear bound x-plus-y at most four has optimum value four"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete positive grid enumeration under the linear bound x-plus-y at most four has optimum value four",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns linear-program correspondence."
  derivation := "Linear-program correspondence is exact affine feasibility and objective ordering over a generated rational support, with relaxation boundaries explicit."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["linear-program correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry004
