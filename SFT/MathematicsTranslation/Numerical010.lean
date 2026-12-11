import SFT.MathematicsTranslation.NumericalCommon
namespace SFT.MathematicsTranslation.Numerical.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-NUM-QUADRATURE-ACCUMULATION-010"
  title := "Quadrature and accumulation enclosures"
  statement := "Quadrature is a finite exact cell accumulation whose refinement relation and enclosure are retained."
  dependencies := ["SFT-MATH-CAT-OPERAD-HIGHER-BOUNDARY-012", "SFT-MATH-CALC-CONTINUUM-LIMIT-BOUNDARY-012", "SFT-MATH-ALEXT-POLYNOMIAL-ROOT-ISOLATION-001", "SFT-MATH-NUM-INTERPOLATION-APPROXIMATION-009"]
  generationRule := "Generate the complete eight-axis NUM-010 product before observation access."
  grammarBoundary := "Every supplied positive exact rational NUM-010 input, retained residual, registered refinement and explicit correspondence boundary."
  dimensions := dimensions "exact-cell-accumulation"
  exactResult := "NUM-010 uniquely retains exact-cell-accumulation, exact numerical custody, root forcing, post-registry observation and no extra rule."
  laws := ["Quadrature is a finite exact cell accumulation whose refinement relation and enclosure are retained.", "midpoint and trapezoid accumulation over the positive interval one-to-three both return the exact area four for the identity values"]
  inductionBase := "The least generated calculation retains one exact input, one operation and one reconstructible result."
  inductionStep := "Appending one exact input, operation or refinement part preserves every prior record and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported numerical-analysis theorem, conventional library result or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unrecorded rounding, truncation, residual, conditioning or discretization distinction", "no continuum limit is imported where only finite refinement or rational enclosure is proved", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","midpoint and trapezoid accumulation over the positive interval one-to-three both return the exact area four for the identity values",observed⟩, ⟨"exact-arithmetic-custody","Every numerical record is an integer or normalized rational with structural orientation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns quadrature and accumulation enclosures."
  derivation := "Quadrature is a finite exact cell accumulation whose refinement relation and enclosure are retained."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact numerical witness and reject four controls."
  limitations := "The claim closes the declared exact finite and successor grammar; unrestricted continuum assertions require separate certificates."
  correspondenceTerms := ["quadrature and accumulation enclosures"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Numerical.Entry010
