import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-FINITE-DIFFERENCE-001"
  title := "Exact finite difference and local change"
  statement := "Finite difference is the exact held/opposed change between adjacent generated values, with magnitude represented nonnegatively."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002"]
  generationRule := "Generate the complete eight-axis CALC-001 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-001 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "oriented-local-change"
  exactResult := "CALC-001 uniquely retains oriented-local-change, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["Finite difference is the exact held/opposed change between adjacent generated values, with magnitude represented nonnegatively.", "the exact local changes of one four nine sixteen are three five seven"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact local changes of one four nine sixteen are three five seven",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact finite difference and local change."
  derivation := "Finite difference is the exact held/opposed change between adjacent generated values, with magnitude represented nonnegatively."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["exact finite difference and local change"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry001
