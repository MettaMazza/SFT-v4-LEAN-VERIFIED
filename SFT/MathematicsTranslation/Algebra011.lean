import SFT.MathematicsTranslation.AlgebraCommon
namespace SFT.MathematicsTranslation.Algebra.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-MATH-ALG-COMPATIBLE-ALGEBRA-PRODUCT-011"
  title := "Algebras and compatible products"
  statement := "An algebra adds an internal product compatible with exact scalar action through bilinearity."
  dependencies := ["SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-ARITH-CONGRUENCE-010", "SFT-MATH-ALG-MODULE-SCALAR-ACTION-010"]
  generationRule := "Generate the complete eight-axis ALG-011 product before observation access."
  grammarBoundary := "Every supplied positive finite ALG-011 carrier and operation table with identity, tuple and successor boundaries retained."
  dimensions := dimensions "bilinear-internal-product"
  exactResult := "ALG-011 uniquely retains bilinear-internal-product, complete operation custody, root forcing, post-registry observation and no extra rule."
  laws := ["An algebra adds an internal product compatible with exact scalar action through bilinearity.", "coordinatewise exact product is bilinear over the generated two-coordinate carrier"]
  inductionBase := "The least nonempty operation table exhibits the relation with all carriers retained."
  inductionStep := "Appending one carrier generates every new operation tuple exactly once while preserving the prior table."
  boundaryExclusions := ["no imported algebraic axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite algebraic carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","coordinatewise exact product is bilinear over the generated two-coordinate carrier",observed⟩, ⟨"complete-operation-census","Every declared operation tuple is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns algebras and compatible products."
  derivation := "An algebra adds an internal product compatible with exact scalar action through bilinearity."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact algebra witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite carriers require separate certificates."
  correspondenceTerms := ["algebras and compatible products"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Algebra.Entry011
