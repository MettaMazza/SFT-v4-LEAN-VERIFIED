import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-DIFFERENCE-ACCUMULATION-004"
  title := "Fundamental difference-accumulation correspondence"
  statement := "Difference and accumulation are exact reversals when every intermediate held/opposed change is retained."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002", "SFT-MATH-CALC-ACCUMULATION-SUMS-003"]
  generationRule := "Generate the complete eight-axis CALC-004 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-004 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "telescoping-reconstruction"
  exactResult := "CALC-004 uniquely retains telescoping-reconstruction, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["Difference and accumulation are exact reversals when every intermediate held/opposed change is retained.", "the accumulated local changes reconstruct the terminal value exactly"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the accumulated local changes reconstruct the terminal value exactly",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns fundamental difference-accumulation correspondence."
  derivation := "Difference and accumulation are exact reversals when every intermediate held/opposed change is retained."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["fundamental difference-accumulation correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry004
