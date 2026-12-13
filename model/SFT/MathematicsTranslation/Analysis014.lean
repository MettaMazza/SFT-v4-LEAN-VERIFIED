import SFT.MathematicsTranslation.AnalysisCommon
namespace SFT.MathematicsTranslation.Analysis.Entry014
def observed : Bool := observation 14
def spec : LawSpec where
  claimId := "SFT-MATH-ANAL-NONLINEAR-CONTRACTION-014"
  title := "Nonlinear analysis and contraction boundaries"
  statement := "A contraction boundary is an exact pair-distance reduction law with a separately witnessed fixed carrier."
  dependencies := ["SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LINEAR-OPERATOR-DECOMPOSITION-014", "SFT-MATH-ANAL-DISTRIBUTIONAL-WEAK-OBSERVATION-013"]
  generationRule := "Generate the complete eight-axis ANAL-014 product before observation access."
  grammarBoundary := "Every supplied positive finite ANAL-014 support with carrier, relation, phase and successor boundaries retained."
  dimensions := dimensions "exact-contraction-fixed-carrier"
  exactResult := "ANAL-014 uniquely retains exact-contraction-fixed-carrier, complete analytic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A contraction boundary is an exact pair-distance reduction law with a separately witnessed fixed carrier.", "the affine half-contraction halves every exact pair distance and retains fixed carrier one"]
  inductionBase := "The least nonempty analytic support exhibits the relation with every carrier retained."
  inductionStep := "Appending one term, coordinate or truncation preserves the prior support and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum, infinity, imaginary scalar, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite sequence space or continuum function space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the affine half-contraction halves every exact pair distance and retains fixed carrier one",observed⟩, ⟨"complete-support-census","Every declared term, transform or truncation is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns nonlinear analysis and contraction boundaries."
  derivation := "A contraction boundary is an exact pair-distance reduction law with a separately witnessed fixed carrier."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact analysis witness and reject four controls."
  limitations := "The claim closes the declared finite-support successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["nonlinear analysis and contraction boundaries"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Analysis.Entry014
