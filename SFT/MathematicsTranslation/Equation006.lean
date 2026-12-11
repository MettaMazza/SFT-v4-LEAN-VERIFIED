import SFT.MathematicsTranslation.EquationCommon
namespace SFT.MathematicsTranslation.Equation.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-MATH-EQN-INTEGRAL-CORRESPONDENCE-006"
  title := "Integral-equation correspondence"
  statement := "Integral-equation correspondence is a finite accumulation relation with exact kernel, source and refinement custody."
  dependencies := ["SFT-MATH-CALC-DIFFERENCE-ACCUMULATION-004", "SFT-MATH-ANAL-NONLINEAR-CONTRACTION-014", "SFT-MATH-EQN-BOUNDARY-INITIAL-WELL-POSED-005"]
  generationRule := "Generate the complete eight-axis EQN-006 product before observation access."
  grammarBoundary := "Every supplied positive finite EQN-006 problem with record, equation, orientation and depth boundaries retained."
  dimensions := dimensions "finite-accumulation-equation"
  exactResult := "EQN-006 uniquely retains finite-accumulation-equation, complete solution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Integral-equation correspondence is a finite accumulation relation with exact kernel, source and refinement custody.", "the finite Volterra accumulation equation x_n equals one plus all earlier x values generates one two four eight"]
  inductionBase := "The least nonempty equation problem exhibits the relation with every record retained."
  inductionStep := "Appending one time, grid or refinement step preserves the prior solution and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum equation, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite solution trajectory or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the finite Volterra accumulation equation x_n equals one plus all earlier x values generates one two four eight",observed⟩, ⟨"complete-solution-census","Every declared record and solution candidate is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns integral-equation correspondence."
  derivation := "Integral-equation correspondence is a finite accumulation relation with exact kernel, source and refinement custody."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact equation witness and reject four controls."
  limitations := "The claim closes the declared finite-depth grammar; unrestricted continuum or blow-up claims require separate certificates."
  correspondenceTerms := ["integral-equation correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Equation.Entry006
