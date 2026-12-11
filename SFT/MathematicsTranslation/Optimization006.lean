import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-CONVEX-CORRESPONDENCE-006"
  title := "Convex optimization correspondence"
  statement := "Convex correspondence is exact midpoint or held-distance ordering over generated rational supports, not an imported continuum theorem."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-INTEGER-COMBINATORIAL-005"]
  generationRule := "Generate the complete eight-axis OPT-006 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-006 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "held-distance-convex-minimum"
  exactResult := "OPT-006 uniquely retains held-distance-convex-minimum, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["Convex correspondence is exact midpoint or held-distance ordering over generated rational supports, not an imported continuum theorem.", "the exact convex held-distance-square objective on labels one through five has unique minimizer three"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact convex held-distance-square objective on labels one through five has unique minimizer three",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns convex optimization correspondence."
  derivation := "Convex correspondence is exact midpoint or held-distance ordering over generated rational supports, not an imported continuum theorem."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["convex optimization correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry006
