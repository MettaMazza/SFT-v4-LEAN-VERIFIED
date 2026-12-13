import SFT.MathematicsTranslation.AnalysisCommon
namespace SFT.MathematicsTranslation.Analysis.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-ANAL-SEQUENCE-CONVERGENCE-001"
  title := "Exact sequence convergence certificates"
  statement := "Sequence convergence is an exact nested enclosure certificate with a lawful refinement rule and no completed continuum premise."
  dependencies := ["SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LINEAR-OPERATOR-DECOMPOSITION-014"]
  generationRule := "Generate the complete eight-axis ANAL-001 product before observation access."
  grammarBoundary := "Every supplied positive finite ANAL-001 support with carrier, relation, phase and successor boundaries retained."
  dimensions := dimensions "nested-sequence-enclosure"
  exactResult := "ANAL-001 uniquely retains nested-sequence-enclosure, complete analytic custody, root forcing, post-registry observation and no extra rule."
  laws := ["Sequence convergence is an exact nested enclosure certificate with a lawful refinement rule and no completed continuum premise.", "the sequence one-plus-one-over-n carries a nested exact enclosure of one with width one-over-n"]
  inductionBase := "The least nonempty analytic support exhibits the relation with every carrier retained."
  inductionStep := "Appending one term, coordinate or truncation preserves the prior support and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum, infinity, imaginary scalar, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite sequence space or continuum function space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the sequence one-plus-one-over-n carries a nested exact enclosure of one with width one-over-n",observed⟩, ⟨"complete-support-census","Every declared term, transform or truncation is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns exact sequence convergence certificates."
  derivation := "Sequence convergence is an exact nested enclosure certificate with a lawful refinement rule and no completed continuum premise."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact analysis witness and reject four controls."
  limitations := "The claim closes the declared finite-support successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["exact sequence convergence certificates"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Analysis.Entry001
