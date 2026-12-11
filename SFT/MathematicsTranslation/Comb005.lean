import SFT.MathematicsTranslation.CombCommon
namespace SFT.MathematicsTranslation.Comb.Entry005
def observed : Bool := observation005
def spec : LawSpec where
  claimId := "SFT-MATH-COMB-RECURRENCE-GENERATING-005"
  title := "Recurrence and generating-function counting"
  statement := "A combinatorial recurrence is a disjoint compositional decomposition whose successor counts exactly reconstruct the next generated family."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003", "SFT-MATH-COMB-PIGEONHOLE-OCCUPANCY-004"]
  generationRule := "Generate the complete eight-axis COMB-005 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-005 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "compositional-count-recurrence"
  exactResult := "COMB-005 uniquely retains compositional-count-recurrence, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["A combinatorial recurrence is a disjoint compositional decomposition whose successor counts exactly reconstruct the next generated family.", "binary-word counts through depth eight obey one two four eight and exact doubling"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","binary-word counts through depth eight obey one two four eight and exact doubling",observed⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns recurrence and generating-function counting."
  derivation := "A combinatorial recurrence is a disjoint compositional decomposition whose successor counts exactly reconstruct the next generated family."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["recurrence and generating-function counting"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Comb.Entry005
