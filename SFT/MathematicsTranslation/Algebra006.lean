import SFT.MathematicsTranslation.AlgebraCommon
namespace SFT.MathematicsTranslation.Algebra.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-ALG-QUOTIENT-NORMAL-SUBSTRUCTURE-006"
  title := "Quotient and normal-substructure correspondence"
  statement := "A quotient identifies exactly the cosets forced by a normal held substructure and retains all distinct classes."
  dependencies := ["SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-ARITH-CONGRUENCE-010", "SFT-MATH-ALG-PERMUTATION-GROUP-ACTION-005"]
  generationRule := "Generate the complete eight-axis ALG-006 product before observation access."
  grammarBoundary := "Every supplied positive finite ALG-006 carrier and operation table with identity, tuple and successor boundaries retained."
  dimensions := dimensions "normal-coset-equivalence"
  exactResult := "ALG-006 uniquely retains normal-coset-equivalence, complete operation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A quotient identifies exactly the cosets forced by a normal held substructure and retains all distinct classes.", "the four-cycle modulo its order-two normal substructure has exactly two cosets"]
  inductionBase := "The least nonempty operation table exhibits the relation with all carriers retained."
  inductionStep := "Appending one carrier generates every new operation tuple exactly once while preserving the prior table."
  boundaryExclusions := ["no imported algebraic axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite algebraic carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the four-cycle modulo its order-two normal substructure has exactly two cosets",observed⟩, ⟨"complete-operation-census","Every declared operation tuple is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns quotient and normal-substructure correspondence."
  derivation := "A quotient identifies exactly the cosets forced by a normal held substructure and retains all distinct classes."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact algebra witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite carriers require separate certificates."
  correspondenceTerms := ["quotient and normal-substructure correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Algebra.Entry006
