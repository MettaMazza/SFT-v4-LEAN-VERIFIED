import SFT.MathematicsTranslation.CombCommon
namespace SFT.MathematicsTranslation.Comb.Entry001
def observed : Bool := observation001
def spec : LawSpec where
  claimId := "SFT-MATH-COMB-COUNTING-LAWS-001"
  title := "Product, sum and bijection counting laws"
  statement := "Finite counting is forced by complete disjoint junction, complete pair incidence and exact reversible pairing; no object is omitted or counted twice."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003"]
  generationRule := "Generate the complete eight-axis COMB-001 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-001 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "disjoint-sum-product-bijection-count"
  exactResult := "COMB-001 uniquely retains disjoint-sum-product-bijection-count, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["Finite counting is forced by complete disjoint junction, complete pair incidence and exact reversible pairing; no object is omitted or counted twice.", "three and four disjoint carriers sum to seven and pair to twelve"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","three and four disjoint carriers sum to seven and pair to twelve",observed⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns product, sum and bijection counting laws."
  derivation := "Finite counting is forced by complete disjoint junction, complete pair incidence and exact reversible pairing; no object is omitted or counted twice."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["product, sum and bijection counting laws"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Comb.Entry001
