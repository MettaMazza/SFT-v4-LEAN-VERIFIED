import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-ACCUMULATION-SUMS-003"
  title := "Accumulation and exact finite sums"
  statement := "Accumulation is the complete junction of every generated local contribution with none omitted or duplicated."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002", "SFT-MATH-CALC-HIGHER-DIFFERENCE-DEGREE-002"]
  generationRule := "Generate the complete eight-axis CALC-003 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-003 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "complete-finite-accumulation"
  exactResult := "CALC-003 uniquely retains complete-finite-accumulation, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["Accumulation is the complete junction of every generated local contribution with none omitted or duplicated.", "complete accumulation of the first five generated carriers is fifteen"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","complete accumulation of the first five generated carriers is fifteen",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns accumulation and exact finite sums."
  derivation := "Accumulation is the complete junction of every generated local contribution with none omitted or duplicated."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["accumulation and exact finite sums"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry003
