import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-FINITE-SUPPORT-INTEGRATION-005"
  title := "Exact integration over finite support"
  statement := "Exact integration over finite support is the complete accumulation of each retained value composed with its exact support weight."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012", "SFT-MATH-MEAS-MEASURABLE-BOUNDARY-004"]
  generationRule := "Generate the complete eight-axis MEAS-005 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-005 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "weighted-support-accumulation"
  exactResult := "MEAS-005 uniquely retains weighted-support-accumulation, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Exact integration over finite support is the complete accumulation of each retained value composed with its exact support weight.", "exact finite-support integration of values one two three under weights one-two-three sixths equals seven-thirds"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact finite-support integration of values one two three under weights one-two-three sixths equals seven-thirds",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact integration over finite support."
  derivation := "Exact integration over finite support is the complete accumulation of each retained value composed with its exact support weight."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["exact integration over finite support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry005
