import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-HELD-ORIENTATION-SIGNED-008"
  title := "Signed-measure replacement by held orientation"
  statement := "Signed-measure correspondence uses separate held and opposed positive ledgers; cancellation is an exact relation and never a negative proof scalar."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012", "SFT-MATH-MEAS-PRODUCT-CONDITIONAL-SUPPORT-007"]
  generationRule := "Generate the complete eight-axis MEAS-008 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-008 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "held-opposed-measure-ledger"
  exactResult := "MEAS-008 uniquely retains held-opposed-measure-ledger, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Signed-measure correspondence uses separate held and opposed positive ledgers; cancellation is an exact relation and never a negative proof scalar.", "held three-fourths decomposes into opposed one-fourth plus retained held one-half without a negative scalar"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","held three-fourths decomposes into opposed one-fourth plus retained held one-half without a negative scalar",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns signed-measure replacement by held orientation."
  derivation := "Signed-measure correspondence uses separate held and opposed positive ledgers; cancellation is an exact relation and never a negative proof scalar."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["signed-measure replacement by held orientation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry008
