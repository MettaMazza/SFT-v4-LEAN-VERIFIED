import SFT.MathematicsTranslation.AnalysisCommon
namespace SFT.MathematicsTranslation.Analysis.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-MATH-ANAL-ORTHOGONAL-BASIS-EXPANSION-012"
  title := "Orthogonality and basis expansion correspondence"
  statement := "Orthogonal expansion correspondence requires absent cross-pairing and exact reconstruction from all retained basis coordinates."
  dependencies := ["SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LINEAR-OPERATOR-DECOMPOSITION-014", "SFT-MATH-ANAL-CONVOLUTION-CORRELATION-011"]
  generationRule := "Generate the complete eight-axis ANAL-012 product before observation access."
  grammarBoundary := "Every supplied positive finite ANAL-012 support with carrier, relation, phase and successor boundaries retained."
  dimensions := dimensions "orthogonal-coordinate-reconstruction"
  exactResult := "ANAL-012 uniquely retains orthogonal-coordinate-reconstruction, complete analytic custody, root forcing, post-registry observation and no extra rule."
  laws := ["Orthogonal expansion correspondence requires absent cross-pairing and exact reconstruction from all retained basis coordinates.", "the two coordinate basis carriers are orthogonal and reconstruct three-two exactly"]
  inductionBase := "The least nonempty analytic support exhibits the relation with every carrier retained."
  inductionStep := "Appending one term, coordinate or truncation preserves the prior support and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum, infinity, imaginary scalar, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite sequence space or continuum function space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the two coordinate basis carriers are orthogonal and reconstruct three-two exactly",observed⟩, ⟨"complete-support-census","Every declared term, transform or truncation is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns orthogonality and basis expansion correspondence."
  derivation := "Orthogonal expansion correspondence requires absent cross-pairing and exact reconstruction from all retained basis coordinates."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact analysis witness and reject four controls."
  limitations := "The claim closes the declared finite-support successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["orthogonality and basis expansion correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Analysis.Entry012
