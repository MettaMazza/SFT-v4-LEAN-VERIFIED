import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-INTEGRAL-REFINEMENT-SUMS-008"
  title := "Integral correspondence through refinement sums"
  statement := "Integral correspondence is the common exact enclosure of lower and upper finite accumulation sums under certified refinement."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002", "SFT-MATH-CALC-DERIVATIVE-SHRINKING-PARTS-007"]
  generationRule := "Generate the complete eight-axis CALC-008 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-008 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "lower-upper-refinement-accumulation"
  exactResult := "CALC-008 uniquely retains lower-upper-refinement-accumulation, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["Integral correspondence is the common exact enclosure of lower and upper finite accumulation sums under certified refinement.", "left and right refinement sums for the identity law enclose one-half with exact width one-over-n"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","left and right refinement sums for the identity law enclose one-half with exact width one-over-n",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns integral correspondence through refinement sums."
  derivation := "Integral correspondence is the common exact enclosure of lower and upper finite accumulation sums under certified refinement."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["integral correspondence through refinement sums"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry008
