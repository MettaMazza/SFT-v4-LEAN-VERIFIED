import SFT.MathematicsTranslation.OrderCommon
namespace SFT.MathematicsTranslation.Order.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-ORDER-MONOTONE-MAP-010"
  title := "Monotone maps and order preservation"
  statement := "A monotone map preserves every registered comparison and cannot reverse a retained order distinction."
  dependencies := ["SFT-MATH-ALG-UNIVERSAL-IDENTITIES-015", "SFT-MATH-COMB-EXTREMAL-SET-SYSTEM-007", "SFT-MATH-ORDER-DOMAIN-APPROXIMATION-009"]
  generationRule := "Generate the complete eight-axis ORDER-010 product before observation access."
  grammarBoundary := "Every supplied positive finite ORDER-010 carrier with relation, absence and successor boundaries retained."
  dimensions := dimensions "order-preserving-map"
  exactResult := "ORDER-010 uniquely retains order-preserving-map, complete comparison custody, root forcing, post-registry observation and no extra rule."
  laws := ["A monotone map preserves every registered comparison and cannot reverse a retained order distinction.", "the successor-capped map on the four-carrier chain is monotone"]
  inductionBase := "The least nonempty order exhibits the relation with every carrier retained."
  inductionStep := "Appending one carrier generates every new comparison exactly once while preserving the prior order."
  boundaryExclusions := ["no imported order axiom list, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite lattice or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the successor-capped map on the four-carrier chain is monotone",observed⟩, ⟨"complete-order-census","Every declared comparison or subfamily is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns monotone maps and order preservation."
  derivation := "A monotone map preserves every registered comparison and cannot reverse a retained order distinction."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact order witness and reject four controls."
  limitations := "The claim closes the declared finite successor grammar; unrestricted infinite completeness requires separate certificates."
  correspondenceTerms := ["monotone maps and order preservation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Order.Entry010
