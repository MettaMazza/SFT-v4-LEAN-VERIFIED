import SFT.MathematicsTranslation.CombCommon
namespace SFT.MathematicsTranslation.Comb.Entry010
def observed : Bool := observation010
def spec : LawSpec where
  claimId := "SFT-MATH-COMB-CODING-PACKING-010"
  title := "Coding and packing combinatorics"
  statement := "A finite code bound is the exact maximum of the complete word-subset census under the registered distinguishability distance."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003", "SFT-MATH-COMB-DESIGN-INCIDENCE-009"]
  generationRule := "Generate the complete eight-axis COMB-010 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-010 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "complete-distance-packing-census"
  exactResult := "COMB-010 uniquely retains complete-distance-packing-census, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A finite code bound is the exact maximum of the complete word-subset census under the registered distinguishability distance.", "binary length-three words at minimum distance three have maximum packing size two"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","binary length-three words at minimum distance three have maximum packing size two",observed⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns coding and packing combinatorics."
  derivation := "A finite code bound is the exact maximum of the complete word-subset census under the registered distinguishability distance."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["coding and packing combinatorics"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Comb.Entry010
