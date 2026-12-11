import SFT.MathematicsTranslation.CalculusCommon
namespace SFT.MathematicsTranslation.Calculus.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006"
  title := "Rational enclosure convergence"
  statement := "Convergence correspondence is a nested exact rational enclosure whose width refines toward structural absence under a certified rule."
  dependencies := ["SFT-MATH-ARITH-RECURRENCE-SEQUENCE-014", "SFT-MATH-TOPO-CONTINUITY-TRANSPORT-002", "SFT-MATH-CALC-PRODUCT-COMPOSITION-LAWS-005"]
  generationRule := "Generate the complete eight-axis CALC-006 product before observation access."
  grammarBoundary := "Every supplied positive finite CALC-006 sequence with value, change, orientation and refinement boundaries retained."
  dimensions := dimensions "nested-rational-width-refinement"
  exactResult := "CALC-006 uniquely retains nested-rational-width-refinement, complete refinement custody, root forcing, post-registry observation and no extra rule."
  laws := ["Convergence correspondence is a nested exact rational enclosure whose width refines toward structural absence under a certified rule.", "the rational enclosures one to one-plus-one-over-n are nested and their exact widths strictly refine"]
  inductionBase := "The least nonempty generated sequence exhibits the relation with every value retained."
  inductionStep := "Appending one sample or refinement preserves the prior sequence and generates every new difference exactly once."
  boundaryExclusions := ["no imported infinitesimal, continuum theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite limit or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the rational enclosures one to one-plus-one-over-n are nested and their exact widths strictly refine",observed⟩, ⟨"complete-refinement-census","Every declared sample and refinement is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns rational enclosure convergence."
  derivation := "Convergence correspondence is a nested exact rational enclosure whose width refines toward structural absence under a certified rule."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact calculus witness and reject four controls."
  limitations := "The claim closes the declared finite refinement grammar; continuum claims require separate enclosure certificates."
  correspondenceTerms := ["rational enclosure convergence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Calculus.Entry006
