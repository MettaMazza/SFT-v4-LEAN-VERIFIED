import SFT.MathematicsTranslation.NumericalCommon
namespace SFT.MathematicsTranslation.Numerical.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-MATH-NUM-INTERPOLATION-APPROXIMATION-009"
  title := "Interpolation and approximation"
  statement := "Interpolation is an exact weighted reconstruction from registered support; approximation retains its enclosure and residual."
  dependencies := ["SFT-MATH-CAT-OPERAD-HIGHER-BOUNDARY-012", "SFT-MATH-CALC-CONTINUUM-LIMIT-BOUNDARY-012", "SFT-MATH-ALEXT-POLYNOMIAL-ROOT-ISOLATION-001", "SFT-MATH-NUM-LINEAR-SYSTEM-SOLVERS-008"]
  generationRule := "Generate the complete eight-axis NUM-009 product before observation access."
  grammarBoundary := "Every supplied positive exact rational NUM-009 input, retained residual, registered refinement and explicit correspondence boundary."
  dimensions := dimensions "exact-weighted-interpolation"
  exactResult := "NUM-009 uniquely retains exact-weighted-interpolation, exact numerical custody, root forcing, post-registry observation and no extra rule."
  laws := ["Interpolation is an exact weighted reconstruction from registered support; approximation retains its enclosure and residual.", "exact midpoint interpolation between the registered endpoint records gives the uniquely retained midpoint value four"]
  inductionBase := "The least generated calculation retains one exact input, one operation and one reconstructible result."
  inductionStep := "Appending one exact input, operation or refinement part preserves every prior record and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported numerical-analysis theorem, conventional library result or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unrecorded rounding, truncation, residual, conditioning or discretization distinction", "no continuum limit is imported where only finite refinement or rational enclosure is proved", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact midpoint interpolation between the registered endpoint records gives the uniquely retained midpoint value four",observed⟩, ⟨"exact-arithmetic-custody","Every numerical record is an integer or normalized rational with structural orientation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns interpolation and approximation."
  derivation := "Interpolation is an exact weighted reconstruction from registered support; approximation retains its enclosure and residual."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact numerical witness and reject four controls."
  limitations := "The claim closes the declared exact finite and successor grammar; unrestricted continuum assertions require separate certificates."
  correspondenceTerms := ["interpolation and approximation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Numerical.Entry009
