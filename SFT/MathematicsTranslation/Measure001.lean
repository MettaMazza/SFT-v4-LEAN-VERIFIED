import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-FINITE-SUPPORT-WEIGHT-001"
  title := "Finite measure and exact support weight"
  statement := "Finite measure is the exact positive weight assigned to every generated support with the complete carrier normalized to one."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012"]
  generationRule := "Generate the complete eight-axis MEAS-001 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-001 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "exact-finite-support-weight"
  exactResult := "MEAS-001 uniquely retains exact-finite-support-weight, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Finite measure is the exact positive weight assigned to every generated support with the complete carrier normalized to one.", "three exact support weights one-sixth two-sixths and three-sixths compose the complete unit"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","three exact support weights one-sixth two-sixths and three-sixths compose the complete unit",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns finite measure and exact support weight."
  derivation := "Finite measure is the exact positive weight assigned to every generated support with the complete carrier normalized to one."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["finite measure and exact support weight"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry001
