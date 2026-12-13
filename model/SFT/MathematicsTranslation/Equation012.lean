import SFT.MathematicsTranslation.EquationCommon
namespace SFT.MathematicsTranslation.Equation.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-MATH-EQN-EXISTENCE-UNIQUENESS-BLOWUP-012"
  title := "Existence, uniqueness and blow-up boundaries"
  statement := "Existence and uniqueness are certified at every registered finite depth; blow-up claims require a separate depth-independent enclosure and cannot be inferred from growth alone."
  dependencies := ["SFT-MATH-CALC-DIFFERENCE-ACCUMULATION-004", "SFT-MATH-ANAL-NONLINEAR-CONTRACTION-014", "SFT-MATH-EQN-STABILITY-PERTURBATION-011"]
  generationRule := "Generate the complete eight-axis EQN-012 product before observation access."
  grammarBoundary := "Every supplied positive finite EQN-012 problem with record, equation, orientation and depth boundaries retained."
  dimensions := dimensions "finite-depth-existence-uniqueness-boundary"
  exactResult := "EQN-012 uniquely retains finite-depth-existence-uniqueness-boundary, complete solution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Existence and uniqueness are certified at every registered finite depth; blow-up claims require a separate depth-independent enclosure and cannot be inferred from growth alone.", "the squaring recursion has a unique value at every registered finite depth while unrestricted blow-up remains outside the certificate"]
  inductionBase := "The least nonempty equation problem exhibits the relation with every record retained."
  inductionStep := "Appending one time, grid or refinement step preserves the prior solution and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum equation, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite solution trajectory or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the squaring recursion has a unique value at every registered finite depth while unrestricted blow-up remains outside the certificate",observed⟩, ⟨"complete-solution-census","Every declared record and solution candidate is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns existence, uniqueness and blow-up boundaries."
  derivation := "Existence and uniqueness are certified at every registered finite depth; blow-up claims require a separate depth-independent enclosure and cannot be inferred from growth alone."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact equation witness and reject four controls."
  limitations := "The claim closes the declared finite-depth grammar; unrestricted continuum or blow-up claims require separate certificates."
  correspondenceTerms := ["existence, uniqueness and blow-up boundaries"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Equation.Entry012
