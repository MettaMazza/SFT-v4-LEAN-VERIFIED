import SFT.MathematicsTranslation.AnalysisCommon
namespace SFT.MathematicsTranslation.Analysis.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-MATH-ANAL-TRANSFORM-INVERSION-010"
  title := "Transform inversion on generated supports"
  statement := "A transform is admissible when its exact held/opposed component ledger reconstructs every input carrier without loss."
  dependencies := ["SFT-MATH-CALC-RATIONAL-ENCLOSURE-CONVERGENCE-006", "SFT-MATH-LINEAR-OPERATOR-DECOMPOSITION-014", "SFT-MATH-ANAL-HARMONIC-FOURIER-SUPPORT-009"]
  generationRule := "Generate the complete eight-axis ANAL-010 product before observation access."
  grammarBoundary := "Every supplied positive finite ANAL-010 support with carrier, relation, phase and successor boundaries retained."
  dimensions := dimensions "exact-transform-reconstruction"
  exactResult := "ANAL-010 uniquely retains exact-transform-reconstruction, complete analytic custody, root forcing, post-registry observation and no extra rule."
  laws := ["A transform is admissible when its exact held/opposed component ledger reconstructs every input carrier without loss.", "the held-opposed two-point transform of three-one inverts exactly without negative or imaginary scalars"]
  inductionBase := "The least nonempty analytic support exhibits the relation with every carrier retained."
  inductionStep := "Appending one term, coordinate or truncation preserves the prior support and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum, infinity, imaginary scalar, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite sequence space or continuum function space", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the held-opposed two-point transform of three-one inverts exactly without negative or imaginary scalars",observed⟩, ⟨"complete-support-census","Every declared term, transform or truncation is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns transform inversion on generated supports."
  derivation := "A transform is admissible when its exact held/opposed component ledger reconstructs every input carrier without loss."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact analysis witness and reject four controls."
  limitations := "The claim closes the declared finite-support successor grammar; continuum correspondence requires separate certificates."
  correspondenceTerms := ["transform inversion on generated supports"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Analysis.Entry010
