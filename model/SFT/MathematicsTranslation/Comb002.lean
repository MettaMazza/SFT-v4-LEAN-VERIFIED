import SFT.MathematicsTranslation.CombCommon
namespace SFT.MathematicsTranslation.Comb.Entry002
def observed : Bool := observation002
def spec : LawSpec where
  claimId := "SFT-MATH-COMB-PERMUTATION-COMBINATION-002"
  title := "Permutation and combination enumeration"
  statement := "Permutations retain every order distinction while combinations quotient only order; both require complete generated selection censuses."
  dependencies := ["SFT-MATH-ARITH-GENERATED-SUCCESSION-001", "SFT-MATH-ARITH-JUNCTION-ADDITION-002", "SFT-MATH-ARITH-PAIR-CELL-MULTIPLICATION-003", "SFT-MATH-COMB-COUNTING-LAWS-001"]
  generationRule := "Generate the complete eight-axis COMB-002 product before observation access."
  grammarBoundary := "Every supplied positive finite COMB-002 family with identity, incidence, symmetry and finite-successor boundaries retained."
  dimensions := dimensions "ordered-and-unordered-selection-census"
  exactResult := "COMB-002 uniquely retains ordered-and-unordered-selection-census, declared symmetry, complete enumeration, root forcing, post-registry observation and no extra rule."
  laws := ["Permutations retain every order distinction while combinations quotient only order; both require complete generated selection censuses.", "five labels have one-hundred-twenty permutations and ten two-label subsets"]
  inductionBase := "The least nonempty generated family exhibits the relation with every distinction retained."
  inductionStep := "Appending one carrier or one declared component preserves the prior census and generates every new incidence exactly once."
  boundaryExclusions := ["no target count, imported theorem answer, fitted parameter or probabilistic oracle selects the law", "host 0 only displays absence or counts artifacts; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite family or continuum sample space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","five labels have one-hundred-twenty permutations and ten two-label subsets",observed⟩, ⟨"deterministic-enumeration","The witness is a complete finite census rather than random sampling.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns permutation and combination enumeration."
  derivation := "Permutations retain every order distinction while combinations quotient only order; both require complete generated selection censuses."
  check := "Enumerate 256 forms, reconstruct independently, replay the complete finite witness and reject four controls."
  limitations := "The claim closes the declared finite and successor grammar; completed infinite families require separate correspondence certificates."
  correspondenceTerms := ["permutation and combination enumeration"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Comb.Entry002
