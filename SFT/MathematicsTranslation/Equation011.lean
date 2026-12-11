import SFT.MathematicsTranslation.EquationCommon
namespace SFT.MathematicsTranslation.Equation.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-MATH-EQN-STABILITY-PERTURBATION-011"
  title := "Stability and perturbation enclosures"
  statement := "Stability is an exact bound transporting every registered input perturbation to its solution separation."
  dependencies := ["SFT-MATH-CALC-DIFFERENCE-ACCUMULATION-004", "SFT-MATH-ANAL-NONLINEAR-CONTRACTION-014", "SFT-MATH-EQN-CONSERVATION-WEAK-010"]
  generationRule := "Generate the complete eight-axis EQN-011 product before observation access."
  grammarBoundary := "Every supplied positive finite EQN-011 problem with record, equation, orientation and depth boundaries retained."
  dimensions := dimensions "exact-solution-perturbation-bound"
  exactResult := "EQN-011 uniquely retains exact-solution-perturbation-bound, complete solution custody, root forcing, post-registry observation and no extra rule."
  laws := ["Stability is an exact bound transporting every registered input perturbation to its solution separation.", "the half-contraction solution map halves every exact perturbation distance"]
  inductionBase := "The least nonempty equation problem exhibits the relation with every record retained."
  inductionStep := "Appending one time, grid or refinement step preserves the prior solution and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum equation, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite solution trajectory or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the half-contraction solution map halves every exact perturbation distance",observed⟩, ⟨"complete-solution-census","Every declared record and solution candidate is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns stability and perturbation enclosures."
  derivation := "Stability is an exact bound transporting every registered input perturbation to its solution separation."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact equation witness and reject four controls."
  limitations := "The claim closes the declared finite-depth grammar; unrestricted continuum or blow-up claims require separate certificates."
  correspondenceTerms := ["stability and perturbation enclosures"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Equation.Entry011
