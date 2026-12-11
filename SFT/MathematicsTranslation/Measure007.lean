import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-PRODUCT-CONDITIONAL-SUPPORT-007"
  title := "Product measure and conditional support"
  statement := "Product weight composes coordinate weights exactly; conditional support is the retained joint weight relative to its declared nonempty conditioning support."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012", "SFT-MATH-MEAS-REFINEMENT-SUM-INTEGRATION-006"]
  generationRule := "Generate the complete eight-axis MEAS-007 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-007 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "product-and-conditional-support-law"
  exactResult := "MEAS-007 uniquely retains product-and-conditional-support-law, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Product weight composes coordinate weights exactly; conditional support is the retained joint weight relative to its declared nonempty conditioning support.", "product support weights compose to one and exact conditioning recovers the retained second-coordinate weight"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","product support weights compose to one and exact conditioning recovers the retained second-coordinate weight",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns product measure and conditional support."
  derivation := "Product weight composes coordinate weights exactly; conditional support is the retained joint weight relative to its declared nonempty conditioning support."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["product measure and conditional support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry007
