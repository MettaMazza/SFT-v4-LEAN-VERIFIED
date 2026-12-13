import SFT.MathematicsTranslation.CombCommon
namespace SFT.MathematicsTranslation.Comb.Entry004
def observed : Bool := observation004
def spec : LawSpec where
  claimId := "SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004"
  title := "Pigeonhole and occupancy forcing"
  statement := "When more generated carriers occupy fewer boxes, complete enumeration forces a box whose occupancy reaches the exact quotient ceiling correspondence."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003", "SFT-MATH-COMB-INCLUSION-EXCLUSION-003"]
  generationRule := "Generate the complete eight-axis COMB-004 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-004 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "complete-occupancy-lower-bound"
  exactResult := "COMB-004 uniquely retains complete-occupancy-lower-bound, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["When more generated carriers occupy fewer boxes, complete enumeration forces a box whose occupancy reaches the exact quotient ceiling correspondence.", "seven objects in three boxes force at least one box with three objects"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","seven objects in three boxes force at least one box with three objects",observed⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns pigeonhole and occupancy forcing."
  derivation := "When more generated carriers occupy fewer boxes, complete enumeration forces a box whose occupancy reaches the exact quotient ceiling correspondence."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["pigeonhole and occupancy forcing"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Comb.Entry004
