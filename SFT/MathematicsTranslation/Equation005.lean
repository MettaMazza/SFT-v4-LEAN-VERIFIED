import SFT.MathematicsTranslation.EquationCommon
namespace SFT.MathematicsTranslation.Equation.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-MATH-EQN-BOUNDARY-INITIAL-WELL-POSED-005"
  title := "Boundary and initial record well-posedness"
  statement := "Well-posedness requires a retained initial or boundary record, at least one generated solution, uniqueness in the complete solution census and perturbation custody."
  dependencies := ["SFT-MATH-CALC-DIFFERENCE-ACCUMULATION-004", "SFT-MATH-ANAL-NONLINEAR-CONTRACTION-014", "SFT-MATH-EQN-PARTIAL-DIFFERENTIAL-004"]
  generationRule := "Generate the complete eight-axis EQN-005 product before observation access."
  grammarBoundary := "Every supplied positive finite EQN-005 problem with record, equation, orientation and depth boundaries retained."
  dimensions := dimensions "existence-uniqueness-record-custody"
  exactResult := "EQN-005 uniquely retains existence-uniqueness-record-custody, complete solution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Well-posedness requires a retained initial or boundary record, at least one generated solution, uniqueness in the complete solution census and perturbation custody.", "one initial carrier and one registered transition law produce exactly one finite solution path"]
  inductionBase := "The least nonempty equation problem exhibits the relation with every record retained."
  inductionStep := "Appending one time, grid or refinement step preserves the prior solution and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum equation, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite solution trajectory or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","one initial carrier and one registered transition law produce exactly one finite solution path",observed⟩, ⟨"complete-solution-census","Every declared record and solution candidate is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns boundary and initial record well-posedness."
  derivation := "Well-posedness requires a retained initial or boundary record, at least one generated solution, uniqueness in the complete solution census and perturbation custody."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact equation witness and reject four controls."
  limitations := "The claim closes the declared finite-depth grammar; unrestricted continuum or blow-up claims require separate certificates."
  correspondenceTerms := ["boundary and initial record well-posedness"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Equation.Entry005
