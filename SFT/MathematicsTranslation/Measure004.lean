import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-MEASURABLE-BOUNDARY-004"
  title := "Measurable-boundary correspondence"
  statement := "A boundary is measurable when every generated test support decomposes exactly into its retained inside and outside parts."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012", "SFT-MATH-MEAS-OUTER-COVERING-003"]
  generationRule := "Generate the complete eight-axis MEAS-004 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-004 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "exact-boundary-decomposition"
  exactResult := "MEAS-004 uniquely retains exact-boundary-decomposition, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["A boundary is measurable when every generated test support decomposes exactly into its retained inside and outside parts.", "every generated test support decomposes exactly across the retained boundary one-two and its complement"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","every generated test support decomposes exactly across the retained boundary one-two and its complement",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns measurable-boundary correspondence."
  derivation := "A boundary is measurable when every generated test support decomposes exactly into its retained inside and outside parts."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["measurable-boundary correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry004
