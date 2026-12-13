import SFT.MathematicsTranslation.OrderCommon
namespace SFT.MathematicsTranslation.Order.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-MATH-ORDER-FINITE-FIXED-POINT-011"
  title := "Fixed-point existence on finite orders"
  statement := "A monotone self-map on a finite complete order reaches a witnessed fixed point by exact iteration from a boundary carrier."
  dependencies := ["SFT-MATH-ALG-UNIVERSAL-IDENTITIES-015", "SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-ORDER-MONOTONE-MAP-010"]
  generationRule := "Generate the complete eight-axis ORDER-011 product before observation access."
  grammarBoundary := "Every supplied positive finite ORDER-011 carrier with relation, absence and successor boundaries retained."
  dimensions := dimensions "finite-monotone-iteration-fixed-point"
  exactResult := "ORDER-011 uniquely retains finite-monotone-iteration-fixed-point, complete comparison custody, root forcing, post-registry observation and no extra rule."
  laws := ["A monotone self-map on a finite complete order reaches a witnessed fixed point by exact iteration from a boundary carrier.", "the monotone closure map adding carrier one reaches the least fixed point containing one from absence in one transition"]
  inductionBase := "The least nonempty order exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier generates every new comparison exactly once while preserving the prior order."
  boundaryExclusions := ["no imported order axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite lattice or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the monotone closure map adding carrier one reaches the least fixed point containing one from absence in one transition",observed⟩, ⟨"complete-order-census","Every declared comparison or subfamily is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns fixed-point existence on finite orders."
  derivation := "A monotone self-map on a finite complete order reaches a witnessed fixed point by exact iteration from a boundary carrier."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact order witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite completeness requires separate certificates."
  correspondenceTerms := ["fixed-point existence on finite orders"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Order.Entry011
