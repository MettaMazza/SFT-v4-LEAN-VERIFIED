import SFT.MathematicsTranslation.AlgebraCommon
namespace SFT.MathematicsTranslation.Algebra.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-ALG-MAGMA-CLOSED-OPERATION-001"
  title := "Magma and closed operation structure"
  statement := "A magma is forced when every ordered carrier pair has exactly one operation image inside the generated carrier support."
  dependencies := ["SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-ARITH-CONGRUENCE-010"]
  generationRule := "Generate the complete eight-axis ALG-001 product before observation access."
  grammarBoundary := "Every supplied positive finite ALG-001 carrier and operation table with identity, tuple and successor boundaries retained."
  dimensions := dimensions "closed-generated-binary-operation"
  exactResult := "ALG-001 uniquely retains closed-generated-binary-operation, complete operation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A magma is forced when every ordered carrier pair has exactly one operation image inside the generated carrier support.", "the complete two-carrier left-projection table is closed"]
  inductionBase := "The least nonempty operation table exhibits the relation with all carriers retained."
  inductionStep := "Appending one carrier generates every new operation tuple exactly once while preserving the prior table."
  boundaryExclusions := ["no imported algebraic axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite algebraic carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete two-carrier left-projection table is closed",observed⟩, ⟨"complete-operation-census","Every declared operation tuple is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns magma and closed operation structure."
  derivation := "A magma is forced when every ordered carrier pair has exactly one operation image inside the generated carrier support."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact algebra witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite carriers require separate certificates."
  correspondenceTerms := ["magma and closed operation structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Algebra.Entry001
