import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-DIVERGENCE-FLUX-010"
  title := "Discrete divergence and flux correspondence"
  statement := "Discrete divergence accumulates local held/opposed flux; internal faces cancel structurally and the boundary record remains."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002", "SFT-MATH-CALC-MULTIVARIABLE-DIRECTIONAL-009"]
  generationRule := "Generate the complete eight-axis CALC-010 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-010 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "internal-cancellation-boundary-flux"
  exactResult := "CALC-010 uniquely retains internal-cancellation-boundary-flux, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["Discrete divergence accumulates local held/opposed flux; internal faces cancel structurally and the boundary record remains.", "the two local flux changes one and one accumulate to the exact boundary held-opposed magnitude two"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the two local flux changes one and one accumulate to the exact boundary held-opposed magnitude two",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns discrete divergence and flux correspondence."
  derivation := "Discrete divergence accumulates local held/opposed flux; internal faces cancel structurally and the boundary record remains."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["discrete divergence and flux correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry010
