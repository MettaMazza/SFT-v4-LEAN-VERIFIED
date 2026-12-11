import SFT.MathematicsTranslation.AlgebraCommon
namespace SFT.MathematicsTranslation.Algebra.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-ALG-PERMUTATION-GROUP-ACTION-005"
  title := "Permutation-group action"
  statement := "A permutation action is a reversible relabelling composition that preserves the acted carrier support."
  dependencies := ["SFT-MATH-LINEAR-MAP-COMPOSITION-002", "SFT-MATH-ARITH-CONGRUENCE-010", "SFT-MATH-ALG-GROUP-HELD-INVERSE-004"]
  generationRule := "Generate the complete eight-axis ALG-005 product before observation access."
  grammarBoundary := "Every supplied positive finite ALG-005 carrier and operation table with identity, tuple and successor boundaries retained."
  dimensions := dimensions "reversible-carrier-action"
  exactResult := "ALG-005 uniquely retains reversible-carrier-action, complete operation custody, root forcing, post-registry observation and no extra rule."
  laws := ["A permutation action is a reversible relabelling composition that preserves the acted carrier support.", "the six permutations act compositionally and preserve all three carriers"]
  inductionBase := "The least nonempty operation table exhibits the relation with all carriers retained."
  inductionStep := "Appending one carrier generates every new operation tuple exactly once while preserving the prior table."
  boundaryExclusions := ["no imported algebraic axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite algebraic carrier", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the six permutations act compositionally and preserve all three carriers",observed⟩, ⟨"complete-operation-census","Every declared operation tuple is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns permutation-group action."
  derivation := "A permutation action is a reversible relabelling composition that preserves the acted carrier support."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact algebra witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite carriers require separate certificates."
  correspondenceTerms := ["permutation-group action"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Algebra.Entry005
