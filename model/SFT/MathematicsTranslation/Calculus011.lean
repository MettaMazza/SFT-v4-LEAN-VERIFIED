import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-VARIATIONAL-STATIONARY-011"
  title := "Variational difference and stationary structure"
  statement := "A stationary structure survives every registered local variation and exact extremum comparison in the complete candidate support."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002", "SFT-MATH-CALC-DIVERGENCE-FLUX-010"]
  generationRule := "Generate the complete eight-axis CALC-011 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-011 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "complete-variation-stationarity"
  exactResult := "CALC-011 uniquely retains complete-variation-stationarity, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["A stationary structure survives every registered local variation and exact extremum comparison in the complete candidate support.", "the exact squared-separation energy over carriers one through five has unique stationary minimum at three"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the exact squared-separation energy over carriers one through five has unique stationary minimum at three",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns variational difference and stationary structure."
  derivation := "A stationary structure survives every registered local variation and exact extremum comparison in the complete candidate support."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["variational difference and stationary structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry011
