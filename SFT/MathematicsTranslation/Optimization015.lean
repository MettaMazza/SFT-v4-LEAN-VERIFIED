import SFT.MathematicsTranslation.OptimizationCommon
namespace SFT.MathematicsTranslation.Optimization.Entry015
def observed : Bool := observation 15
def spec : LawSpec where
  claimId := "SFT-MATH-OPT-APPROXIMATION-GAP-015"
  title := "Approximation guarantees and gaps"
  statement := "An approximation guarantee requires an exact candidate value and independent optimum bound whose ratio or additive gap is explicitly certified."
  dependencies := ["SFT-MATH-PROB-IDENTIFIABILITY-016", "SFT-MATH-ORDER-MONOTONE-MAP-010", "SFT-MATH-GRAPH-CONNECTIVITY-CUT-FLOW-003", "SFT-MATH-OPT-ROBUST-BOUNDED-UNCERTAINTY-014"]
  generationRule := "Generate the complete eight-axis OPT-015 product before observation access."
  grammarBoundary := "Every supplied positive finite OPT-015 feasible support, objective, path, scenario and registered successor boundary."
  dimensions := dimensions "exact-certified-approximation-gap"
  exactResult := "OPT-015 uniquely retains exact-certified-approximation-gap, complete candidate custody, root forcing, post-registry observation and no extra rule."
  laws := ["An approximation guarantee requires an exact candidate value and independent optimum bound whose ratio or additive gap is explicitly certified.", "a candidate value eight against certified optimum ten retains exact four-fifths ratio and gap two"]
  inductionBase := "The least nonempty feasible support and exact objective generate a complete order and retained optimum class."
  inductionStep := "Appending one feasible form, objective coordinate, path step or scenario preserves all prior comparisons and tests every new relation exactly once."
  boundaryExclusions := ["no axiom, fitted objective, imported optimizer answer or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no opaque solver, sampled feasible subset or unregistered tie breaker", "no unrestricted continuum optimum without a separate exact successor or enclosure certificate", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a candidate value eight against certified optimum ten retains exact four-fifths ratio and gap two",observed⟩, ⟨"complete-feasible-census","Every declared candidate, path or scenario is compared.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns approximation guarantees and gaps."
  derivation := "An approximation guarantee requires an exact candidate value and independent optimum bound whose ratio or additive gap is explicitly certified."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact optimization witness and reject four controls."
  limitations := "The claim closes the declared finite candidate and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["approximation guarantees and gaps"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Optimization.Entry015
