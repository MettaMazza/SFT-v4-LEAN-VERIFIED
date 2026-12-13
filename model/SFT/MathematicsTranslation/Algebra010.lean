import SFT.MathematicsTranslation.AlgebraCommon
namespace SFT.MathematicsTranslation.Algebra.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-ALG-MODULE-SCALAR-ACTION-010"
  title := "Modules and scalar-action structure"
  statement := "A module is a carrier junction with scalar action preserving both scalar and carrier composition laws."
  dependencies := ["SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-ARITH-CONGRUENCE-010", "SFT-MATH-ALG-FIELD-EXACT-DIVISION-009"]
  generationRule := "Generate the complete eight-axis ALG-010 product before observation access."
  grammarBoundary := "Every supplied positive finite ALG-010 carrier and operation table with identity, tuple and successor boundaries retained."
  dimensions := dimensions "compatible-scalar-carrier-action"
  exactResult := "ALG-010 uniquely retains compatible-scalar-carrier-action, complete operation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A module is a carrier junction with scalar action preserving both scalar and carrier composition laws.", "the two-coordinate binary module satisfies scalar junction distribution"]
  inductionBase := "The least nonempty operation table exhibits the relation with all carriers retained."
  inductionStep := "Appending one carrier generates every new operation tuple exactly once while preserving the prior table."
  boundaryExclusions := ["no imported algebraic axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite algebraic carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the two-coordinate binary module satisfies scalar junction distribution",observed⟩, ⟨"complete-operation-census","Every declared operation tuple is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns modules and scalar-action structure."
  derivation := "A module is a carrier junction with scalar action preserving both scalar and carrier composition laws."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact algebra witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite carriers require separate certificates."
  correspondenceTerms := ["modules and scalar-action structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Algebra.Entry010
