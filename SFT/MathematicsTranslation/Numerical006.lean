import SFT.MathematicsTranslation.NumericalCommon
namespace SFT.MathematicsTranslation.Numerical.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-NUM-CONVERGENCE-ORDER-BOUND-006"
  title := "Convergence order with exact bounds"
  statement := "Convergence order is a certified successor relation among exact enclosure widths, not an assumed limiting scalar."
  dependencies := ["SFT-MATH-CAT-OPERAD-HIGHER-BOUNDARY-012", "SFT-MATH-CALC-CONTINUUM-LIMIT-BOUNDARY-012", "SFT-MATH-ALEXT-POLYNOMIAL-ROOT-ISOLATION-001", "SFT-MATH-NUM-CONDITIONING-SENSITIVITY-005"]
  generationRule := "Generate the complete eight-axis NUM-006 product before observation access."
  grammarBoundary := "Every supplied positive exact rational NUM-006 input, retained residual, registered refinement and explicit correspondence boundary."
  dimensions := dimensions "successor-error-contraction"
  exactResult := "NUM-006 uniquely retains successor-error-contraction, exact numerical custody, root forcing, post-registry observation and no extra rule."
  laws := ["Convergence order is a certified successor relation among exact enclosure widths, not an assumed limiting scalar.", "the exact enclosure error family one-over-two-to-n contracts by the forced ratio one-half at every successor"]
  inductionBase := "The least generated calculation retains one exact input, one operation and one reconstructible result."
  inductionStep := "Appending one exact input, operation or refinement part preserves every prior record and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported numerical-analysis theorem, conventional library result or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unrecorded rounding, truncation, residual, conditioning or discretization distinction", "no continuum limit is imported where only finite refinement or rational enclosure is proved", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact enclosure error family one-over-two-to-n contracts by the forced ratio one-half at every successor",observed⟩, ⟨"exact-arithmetic-custody","Every numerical record is an integer or normalized rational with structural orientation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns convergence order with exact bounds."
  derivation := "Convergence order is a certified successor relation among exact enclosure widths, not an assumed limiting scalar."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact numerical witness and reject four controls."
  limitations := "The claim closes the declared exact finite and successor grammar; unrestricted continuum assertions require separate certificates."
  correspondenceTerms := ["convergence order with exact bounds"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Numerical.Entry006
