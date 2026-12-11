import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-OUTER-COVERING-003"
  title := "Outer-measure and covering correspondence"
  statement := "Finite outer-measure correspondence is the least exact weight among every generated cover of the target support."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012", "SFT-MATH-MEAS-DISJOINT-ADDITIVITY-002"]
  generationRule := "Generate the complete eight-axis MEAS-003 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-003 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "complete-cover-minimum-weight"
  exactResult := "MEAS-003 uniquely retains complete-cover-minimum-weight, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Finite outer-measure correspondence is the least exact weight among every generated cover of the target support.", "complete cover enumeration gives target support one-three the least retained cover weight four-sixths"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete cover enumeration gives target support one-three the least retained cover weight four-sixths",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns outer-measure and covering correspondence."
  derivation := "Finite outer-measure correspondence is the least exact weight among every generated cover of the target support."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["outer-measure and covering correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry003
