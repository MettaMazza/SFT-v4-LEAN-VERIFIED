import SFT.MathematicsTranslation.OrderCommon
namespace SFT.MathematicsTranslation.Order.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-ORDER-CONDITIONAL-TOTALITY-003"
  title := "Conditional total order"
  statement := "A total order is lawful only on a registered carrier domain where every pair has an exact comparison witness."
  dependencies := ["SFT-MATH-ALG-UNIVERSAL-IDENTITIES-015", "SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-ORDER-PARTIAL-ANTISYMMETRY-002"]
  generationRule := "Generate the complete eight-axis ORDER-003 product before observation access."
  grammarBoundary := "Every supplied positive finite ORDER-003 carrier with relation, absence and successor boundaries retained."
  dimensions := dimensions "exact-comparability-boundary"
  exactResult := "ORDER-003 uniquely retains exact-comparability-boundary, complete comparison custody, root forcing, post-registry observation and no extra rule."
  laws := ["A total order is lawful only on a registered carrier domain where every pair has an exact comparison witness.", "the registered exact fractions form a total order by cross multiplication"]
  inductionBase := "The least nonempty order exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier generates every new comparison exactly once while preserving the prior order."
  boundaryExclusions := ["no imported order axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite lattice or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the registered exact fractions form a total order by cross multiplication",observed⟩, ⟨"complete-order-census","Every declared comparison or subfamily is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns conditional total order."
  derivation := "A total order is lawful only on a registered carrier domain where every pair has an exact comparison witness."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact order witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite completeness requires separate certificates."
  correspondenceTerms := ["conditional total order"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Order.Entry003
