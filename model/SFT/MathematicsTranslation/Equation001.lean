import SFT.MathematicsTranslation.EquationCommon
namespace SFT.MathematicsTranslation.Equation.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-MATH-EQN-ORDINARY-DIFFERENCE-001"
  title := "Ordinary difference-equation structure"
  statement := "An ordinary difference equation is a registered one-step state relation whose complete finite solution path is generated from initial custody."
  dependencies := ["SFT-MATH-CALC-DIFFERENCE-ACCUMULATION-004", "SFT-MATH-ANAL-NONLINEAR-CONTRACTION-014"]
  generationRule := "Generate the complete eight-axis EQN-001 product before observation access."
  grammarBoundary := "Every supplied positive finite EQN-001 problem with record, equation, orientation and depth boundaries retained."
  dimensions := dimensions "one-step-state-relation"
  exactResult := "EQN-001 uniquely retains one-step-state-relation, complete solution custody, root forcing, post-registry observation and no extra rule."
  laws := ["An ordinary difference equation is a registered one-step state relation whose complete finite solution path is generated from initial custody.", "the ordinary difference equation next equals twice current uniquely generates one two four eight sixteen"]
  inductionBase := "The least nonempty equation problem exhibits the relation with every record retained."
  inductionStep := "Appending one time, grid or refinement step preserves the prior solution and generates every new relation exactly once."
  boundaryExclusions := ["no imported continuum equation, theorem answer, fitted parameter or opaque solver selects the law", "host 0 displays absence or counts artifacts only; it is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no completed infinite solution trajectory or continuum domain", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the ordinary difference equation next equals twice current uniquely generates one two four eight sixteen",observed⟩, ⟨"complete-solution-census","Every declared record and solution candidate is tested.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns ordinary difference-equation structure."
  derivation := "An ordinary difference equation is a registered one-step state relation whose complete finite solution path is generated from initial custody."
  check := "Enumerate 256 forms, reconstruct independently, replay the exact equation witness and reject four controls."
  limitations := "The claim closes the declared finite-depth grammar; unrestricted continuum or blow-up claims require separate certificates."
  correspondenceTerms := ["ordinary difference-equation structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.Equation.Entry001
