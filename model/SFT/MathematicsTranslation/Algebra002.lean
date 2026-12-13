import SFT.MathematicsTranslation.AlgebraCommon
namespace SFT.MathematicsTranslation.Algebra.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-ALG-SEMIGROUP-ASSOCIATIVITY-002"
  title := "Semigroup associativity witnesses"
  statement := "A semigroup is a closed operation whose two three-input bracketings agree on the complete carrier census."
  dependencies := ["SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-ARITH-CONGRUENCE-010", "SFT-MATH-ALG-MAGMA-CLOSED-OPERATION-001"]
  generationRule := "Generate the complete eight-axis ALG-002 product before observation access."
  grammarBoundary := "Every supplied positive finite ALG-002 carrier and operation table with identity, tuple and successor boundaries retained."
  dimensions := dimensions "complete-associativity-census"
  exactResult := "ALG-002 uniquely retains complete-associativity-census, complete operation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A semigroup is a closed operation whose two three-input bracketings agree on the complete carrier census.", "the complete three-carrier cyclic table is associative"]
  inductionBase := "The least nonempty operation table exhibits the relation with all carriers retained."
  inductionStep := "Appending one carrier generates every new operation tuple exactly once while preserving the prior table."
  boundaryExclusions := ["no imported algebraic axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite algebraic carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete three-carrier cyclic table is associative",observed⟩, ⟨"complete-operation-census","Every declared operation tuple is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns semigroup associativity witnesses."
  derivation := "A semigroup is a closed operation whose two three-input bracketings agree on the complete carrier census."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact algebra witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite carriers require separate certificates."
  correspondenceTerms := ["semigroup associativity witnesses"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Algebra.Entry002
