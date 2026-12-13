import SFT.MathematicsTranslation.NumericalCommon
namespace SFT.MathematicsTranslation.Numerical.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-NUM-TRUNCATION-DISCRETIZATION-ERROR-003"
  title := "Truncation and discretization error"
  statement := "Truncation error is the exact retained residual required to reconstruct the untruncated generated relation."
  dependencies := ["SFT-MATH-CAT-OPERAD-HIGHER-BOUNDARY-012", "SFT-MATH-CALC-CONTINUUM-LIMIT-BOUNDARY-012", "SFT-MATH-ALEXT-POLYNOMIAL-ROOT-ISOLATION-001", "SFT-MATH-NUM-INTERVAL-RATIONAL-ENCLOSURE-002"]
  generationRule := "Generate the complete eight-axis NUM-003 product before observation access."
  grammarBoundary := "Every supplied positive exact rational NUM-003 input, retained residual, registered refinement and explicit correspondence boundary."
  dimensions := dimensions "retained-residual-error"
  exactResult := "NUM-003 uniquely retains retained-residual-error, exact numerical custody, root forcing, post-registry observation and no extra rule."
  laws := ["Truncation error is the exact retained residual required to reconstruct the untruncated generated relation.", "the n-part geometric truncation plus its exact retained residual reconstructs One for every generated n"]
  inductionBase := "The least generated calculation retains one exact input, one operation and one reconstructible result."
  inductionStep := "Appending one exact input, operation or refinement part preserves every prior record and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported numerical-analysis theorem, conventional library result or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unrecorded rounding, truncation, residual, conditioning or discretization distinction", "no continuum limit is imported where only finite refinement or rational enclosure is proved", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the n-part geometric truncation plus its exact retained residual reconstructs One for every generated n",observed⟩, ⟨"exact-arithmetic-custody","Every numerical record is an integer or normalized rational with structural orientation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns truncation and discretization error."
  derivation := "Truncation error is the exact retained residual required to reconstruct the untruncated generated relation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact numerical witness and reject four controls."
  limitations := "The claim closes the declared exact finite and successor grammar; unrestricted continuum assertions require separate certificates."
  correspondenceTerms := ["truncation and discretization error"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Numerical.Entry003
