import SFT.MathematicsTranslation.AlgebraCommon
namespace SFT.MathematicsTranslation.Algebra.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-ALG-MONOID-IDENTITY-003"
  title := "Monoid identity witnesses"
  statement := "A monoid adds one uniquely forced two-sided identity carrier to an associative operation."
  dependencies := ["SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-ARITH-CONGRUENCE-010", "SFT-MATH-ALG-SEMIGROUP-ASSOCIATIVITY-002"]
  generationRule := "Generate the complete eight-axis ALG-003 product before observation access."
  grammarBoundary := "Every supplied positive finite ALG-003 carrier and operation table with identity, tuple and successor boundaries retained."
  dimensions := dimensions "unique-two-sided-identity"
  exactResult := "ALG-003 uniquely retains unique-two-sided-identity, complete operation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A monoid adds one uniquely forced two-sided identity carrier to an associative operation.", "carrier one is the two-sided identity of the cyclic monoid"]
  inductionBase := "The least nonempty operation table exhibits the relation with all carriers retained."
  inductionStep := "Appending one carrier generates every new operation tuple exactly once while preserving the prior table."
  boundaryExclusions := ["no imported algebraic axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite algebraic carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","carrier one is the two-sided identity of the cyclic monoid",observed⟩, ⟨"complete-operation-census","Every declared operation tuple is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns monoid identity witnesses."
  derivation := "A monoid adds one uniquely forced two-sided identity carrier to an associative operation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact algebra witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite carriers require separate certificates."
  correspondenceTerms := ["monoid identity witnesses"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Algebra.Entry003
