import SFT.MathematicsTranslation.NumericalCommon
namespace SFT.MathematicsTranslation.Numerical.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-NUM-INTERVAL-RATIONAL-ENCLOSURE-002"
  title := "Interval and rational enclosure arithmetic"
  statement := "Interval arithmetic propagates exact rational lower and upper witnesses without admitting an unrepresented continuum scalar."
  dependencies := ["SFT-MATH-CAT-OPERAD-HIGHER-BOUNDARY-012", "SFT-MATH-CALC-CONTINUUM-LIMIT-BOUNDARY-012", "SFT-MATH-ALEXT-POLYNOMIAL-ROOT-ISOLATION-001", "SFT-MATH-NUM-EXACT-REPRESENTATION-ROUNDING-001"]
  generationRule := "Generate the complete eight-axis NUM-002 product before observation access."
  grammarBoundary := "Every supplied positive exact rational NUM-002 input, retained residual, registered refinement and explicit correspondence boundary."
  dimensions := dimensions "outward-rational-enclosure"
  exactResult := "NUM-002 uniquely retains outward-rational-enclosure, exact numerical custody, root forcing, post-registry observation and no extra rule."
  laws := ["Interval arithmetic propagates exact rational lower and upper witnesses without admitting an unrepresented continuum scalar.", "positive rational interval addition and multiplication retain the exact outward bounds"]
  inductionBase := "The least generated calculation retains one exact input, one operation and one reconstructible result."
  inductionStep := "Appending one exact input, operation or refinement part preserves every prior record and enumerates every new distinction exactly once."
  boundaryExclusions := ["no axiom, imported numerical-analysis theorem, conventional library result or target outcome selects the result", "host 0 denotes structural absence or counts artifacts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no unrecorded rounding, truncation, residual, conditioning or discretization distinction", "no continuum limit is imported where only finite refinement or rational enclosure is proved", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","positive rational interval addition and multiplication retain the exact outward bounds",observed⟩, ⟨"exact-arithmetic-custody","Every numerical record is an integer or normalized rational with structural orientation.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns interval and rational enclosure arithmetic."
  derivation := "Interval arithmetic propagates exact rational lower and upper witnesses without admitting an unrepresented continuum scalar."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact numerical witness and reject four controls."
  limitations := "The claim closes the declared exact finite and successor grammar; unrestricted continuum assertions require separate certificates."
  correspondenceTerms := ["interval and rational enclosure arithmetic"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Numerical.Entry002
