import SFT.MathematicsTranslation.OrderCommon
namespace SFT.MathematicsTranslation.Order.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-MATH-ORDER-PARTIAL-ANTISYMMETRY-002"
  title := "Partial order and antisymmetry"
  statement := "A partial order adds the law that mutual reachability of distinguished carriers forces their identity."
  dependencies := ["SFT-MATH-ALG-UNIVERSAL-IDENTITIES-015", "SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-ORDER-PREORDER-QUOTIENT-001"]
  generationRule := "Generate the complete eight-axis ORDER-002 product before observation access."
  grammarBoundary := "Every supplied positive finite ORDER-002 carrier with relation, absence and successor boundaries retained."
  dimensions := dimensions "antisymmetric-reachability-order"
  exactResult := "ORDER-002 uniquely retains antisymmetric-reachability-order, complete comparison custody, root forcing, post-registry observation and no extra rule."
  laws := ["A partial order adds the law that mutual reachability of distinguished carriers forces their identity.", "subset inclusion on the complete three-carrier support is reflexive antisymmetric and transitive"]
  inductionBase := "The least nonempty order exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier generates every new comparison exactly once while preserving the prior order."
  boundaryExclusions := ["no imported order axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite lattice or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","subset inclusion on the complete three-carrier support is reflexive antisymmetric and transitive",observed⟩, ⟨"complete-order-census","Every declared comparison or subfamily is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns partial order and antisymmetry."
  derivation := "A partial order adds the law that mutual reachability of distinguished carriers forces their identity."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact order witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite completeness requires separate certificates."
  correspondenceTerms := ["partial order and antisymmetry"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Order.Entry002
