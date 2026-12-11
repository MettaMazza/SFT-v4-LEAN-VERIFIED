import SFT.MathematicsTranslation.OrderCommon
namespace SFT.MathematicsTranslation.Order.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-MATH-ORDER-GALOIS-CONNECTION-008"
  title := "Galois connections between orders"
  statement := "A Galois connection is the exact equivalence between one order comparison and its reversed adjoint comparison."
  dependencies := ["SFT-MATH-ALG-UNIVERSAL-IDENTITIES-015", "SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-ORDER-CLOSURE-SYSTEM-007"]
  generationRule := "Generate the complete eight-axis ORDER-008 product before observation access."
  grammarBoundary := "Every supplied positive finite ORDER-008 carrier with relation, absence and successor boundaries retained."
  dimensions := dimensions "adjoint-order-equivalence"
  exactResult := "ORDER-008 uniquely retains adjoint-order-equivalence, complete comparison custody, root forcing, post-registry observation and no extra rule."
  laws := ["A Galois connection is the exact equivalence between one order comparison and its reversed adjoint comparison.", "direct image and inverse image satisfy the Galois connection equivalence on every finite subset pair"]
  inductionBase := "The least nonempty order exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier generates every new comparison exactly once while preserving the prior order."
  boundaryExclusions := ["no imported order axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite lattice or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","direct image and inverse image satisfy the Galois connection equivalence on every finite subset pair",observed⟩, ⟨"complete-order-census","Every declared comparison or subfamily is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns galois connections between orders."
  derivation := "A Galois connection is the exact equivalence between one order comparison and its reversed adjoint comparison."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact order witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite completeness requires separate certificates."
  correspondenceTerms := ["galois connections between orders"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Order.Entry008
