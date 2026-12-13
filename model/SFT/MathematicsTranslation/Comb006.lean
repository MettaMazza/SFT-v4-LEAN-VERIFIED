import SFT.MathematicsTranslation.CombCommon
namespace SFT.MathematicsTranslation.Comb.Entry006
def observed : Bool := observation006
def spec : LawSpec where
  claimId := "SFT-MATH-COMB-PARTITION-INCIDENCE-006"
  title := "Integer partitions and Young-type incidence"
  statement := "An integer partition is a complete unordered positive-part decomposition with every cell and incidence retained."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003", "SFT-MATH-COMB-RECURRENCE-GENERATING-005"]
  generationRule := "Generate the complete eight-axis COMB-006 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-006 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "unordered-positive-part-incidence"
  exactResult := "COMB-006 uniquely retains unordered-positive-part-incidence, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["An integer partition is a complete unordered positive-part decomposition with every cell and incidence retained.", "five has seven unordered positive partitions and every diagram retains five cells"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","five has seven unordered positive partitions and every diagram retains five cells",observed⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns integer partitions and young-type incidence."
  derivation := "An integer partition is a complete unordered positive-part decomposition with every cell and incidence retained."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["integer partitions and young-type incidence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Comb.Entry006
