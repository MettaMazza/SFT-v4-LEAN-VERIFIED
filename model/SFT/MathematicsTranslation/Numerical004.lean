import SFT.MathematicsTranslation.NumericalCommon
namespace SFT.MathematicsTranslation.Numerical.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-NUM-FORWARD-BACKWARD-STABILITY-004"
  title := "Forward and backward stability"
  statement := "Forward and backward stability are separate exact gaps between retained problem, result and reconstructed input records."
  dependencies := ["SFT-MATH-CAT-OPERAD-HIGHER-BOUNDARY-012", "SFT-MATH-CALC-CONTINUUM-LIMIT-BOUNDARY-012", "SFT-MATH-ALEXT-POLYNOMIAL-ROOT-ISOLATION-001", "SFT-MATH-NUM-TRUNCATION-DISCRETIZATION-ERROR-003"]
  generationRule := "Generate the complete eight-axis NUM-004 product before observation access."
  grammarBoundary := "Every supplied positive exact rational NUM-004 input, retained residual, registered refinement and explicit correspondence boundary."
  dimensions := dimensions "forward-backward-exact-gap"
  exactResult := "NUM-004 uniquely retains forward-backward-exact-gap, exact numerical custody, root forcing, post-registry observation and no extra rule."
  laws := ["Forward and backward stability are separate exact gaps between retained problem, result and reconstructed input records.", "the declared approximate solution has exact forward gap one-thirtieth and exact backward coefficient gap one-twenty-third"]
  inductionBase := "The least generated calculation retains one exact input, one operation and one reconstructible result."
  inductionStep := "Appending one exact input, operation or refinement part preserves every prior record and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported numerical-analysis theorem, conventional library result or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unrecorded rounding, truncation, residual, conditioning or discretization distinction", "no continuum limit is imported where only finite refinement or rational enclosure is proved", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the declared approximate solution has exact forward gap one-thirtieth and exact backward coefficient gap one-twenty-third",observed⟩, ⟨"exact-arithmetic-custody","Every numerical record is an integer or normalized rational with structural orientation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns forward and backward stability."
  derivation := "Forward and backward stability are separate exact gaps between retained problem, result and reconstructed input records."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact numerical witness and reject four controls."
  limitations := "The claim closes the declared exact finite and successor grammar; unrestricted continuum assertions require separate certificates."
  correspondenceTerms := ["forward and backward stability"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Numerical.Entry004
