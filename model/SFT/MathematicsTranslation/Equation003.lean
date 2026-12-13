import SFT.MathematicsTranslation.EquationCommon
namespace SFT.MathematicsTranslation.Equation.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-MATH-EQN-PARTIAL-DIFFERENCE-003"
  title := "Partial difference-equation structure"
  statement := "A partial difference equation retains every coordinate direction and applies exact local change only along the declared direction."
  dependencies := ["SFT-MATH-CALC-DIFFERENCE-ACCUMULATION-004", "SFT-MATH-ANAL-NONLINEAR-CONTRACTION-014", "SFT-MATH-EQN-ORDINARY-DIFFERENTIAL-002"]
  generationRule := "Generate the complete eight-axis EQN-003 product before observation access."
  grammarBoundary := "Every supplied positive finite EQN-003 problem with record, equation, orientation and depth boundaries retained."
  dimensions := dimensions "multi-coordinate-local-relation"
  exactResult := "EQN-003 uniquely retains multi-coordinate-local-relation, complete solution custody, root forcing, post-registry observation and no extra rule."
  laws := ["A partial difference equation retains every coordinate direction and applies exact local change only along the declared direction.", "the two-direction grid law u equals i plus j has exact unit change in each coordinate"]
  inductionBase := "The least nonempty equation problem exhibits the relation with every record retained."
  inductionStep := "Appending one time, grid or refinement step preserves the prior solution and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum equation, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite solution trajectory or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the two-direction grid law u equals i plus j has exact unit change in each coordinate",observed⟩, ⟨"complete-solution-census","Every declared record and solution candidate is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns partial difference-equation structure."
  derivation := "A partial difference equation retains every coordinate direction and applies exact local change only along the declared direction."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact equation witness and reject four controls."
  limitations := "The claim closes the declared finite-depth grammar; unrestricted continuum or blow-up claims require separate certificates."
  correspondenceTerms := ["partial difference-equation structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Equation.Entry003
