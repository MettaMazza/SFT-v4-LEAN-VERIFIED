import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-CONVERGENCE-FINITE-WITNESS-010"
  title := "Convergence-of-measures finite witness boundary"
  statement := "Convergence-of-measures correspondence requires exact finite witness widths at every registered successor; completed infinite equality remains outside the certificate."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012", "SFT-MATH-MEAS-DISTRIBUTION-OBSERVATION-009"]
  generationRule := "Generate the complete eight-axis MEAS-010 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-010 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "successor-refined-measure-enclosure"
  exactResult := "MEAS-010 uniquely retains successor-refined-measure-enclosure, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Convergence-of-measures correspondence requires exact finite witness widths at every registered successor; completed infinite equality remains outside the certificate.", "the finite convergence witness widths one-over-n-plus-one decrease at every generated successor while completed convergence is not claimed"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the finite convergence witness widths one-over-n-plus-one decrease at every generated successor while completed convergence is not claimed",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns convergence-of-measures finite witness boundary."
  derivation := "Convergence-of-measures correspondence requires exact finite witness widths at every registered successor; completed infinite equality remains outside the certificate."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["convergence-of-measures finite witness boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry010
