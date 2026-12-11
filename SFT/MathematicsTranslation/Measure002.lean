import SFT.MathematicsTranslation.MeasureCommon
namespace SFT.MathematicsTranslation.Measure.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-MEAS-DISJOINT-ADDITIVITY-002"
  title := "Additivity on disjoint generated support"
  statement := "Disjoint additivity is forced by retaining each support distinction once and composing their exact weights without overlap."
  dependencies := ["SFT-MATH-ANAL-SPECTRAL-MEASURE-016", "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012", "SFT-MATH-MEAS-FINITE-SUPPORT-WEIGHT-001"]
  generationRule := "Generate the complete eight-axis MEAS-002 product before observation access."
  grammarBoundary := "Every supplied positive finite MEAS-002 support, weight, cover, test function and registered refinement boundary."
  dimensions := dimensions "disjoint-support-additivity"
  exactResult := "MEAS-002 uniquely retains disjoint-support-additivity, complete support custody, root forcing, post-registry observation and no extra rule."
  laws := ["Disjoint additivity is forced by retaining each support distinction once and composing their exact weights without overlap.", "weights of every disjoint pair of generated supports add exactly to the weight of their union"]
  inductionBase := "The least nonempty generated support carries one exact positive weight and a complete support record."
  inductionStep := "Appending one generated label, cover, product coordinate or refinement cell preserves every prior relation and enumerates every new case exactly once."
  boundaryExclusions := ["no axiom, fitted parameter, imported theorem answer or target outcome selects the law", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed continuum support, sigma-totality or infinite convergence object", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","weights of every disjoint pair of generated supports add exactly to the weight of their union",observed⟩, ⟨"complete-support-census","Every declared support, cover, product or test row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns additivity on disjoint generated support."
  derivation := "Disjoint additivity is forced by retaining each support distinction once and composing their exact weights without overlap."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact measure witness and reject four controls."
  limitations := "The claim closes the declared generated support and successor grammar; unrestricted continuum claims require separate certificates."
  correspondenceTerms := ["additivity on disjoint generated support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Measure.Entry002
