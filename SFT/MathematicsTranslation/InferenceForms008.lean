import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-LIKELIHOOD-CORRESPONDENCE-008"
  title := "Likelihood correspondence on exact support"
  statement := "Likelihood correspondence begins with exact evidence-compatible multiplicities; normalized stochastic likelihoods are typed translations only when their measure law is separately forced."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-EVIDENCE-ACCUMULATION-007"]
  generationRule := "Generate the complete eight-axis INFER-008 product before observation access."
  grammarBoundary := "Every positive finite INFER-008 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "compatibility-multiplicity-correspondence"
  exactResult := "INFER-008 uniquely retains compatibility-multiplicity-correspondence, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Likelihood correspondence begins with exact evidence-compatible multiplicities; normalized stochastic likelihoods are typed translations only when their measure law is separately forced.", "exact compatibility multiplicities two, one and one are retained as counts without importing normalized likelihoods"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","exact compatibility multiplicities two, one and one are retained as counts without importing normalized likelihoods",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns likelihood correspondence on exact support and forbids omission or duplicate ownership."
  derivation := "Likelihood correspondence begins with exact evidence-compatible multiplicities; normalized stochastic likelihoods are typed translations only when their measure law is separately forced."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["likelihood correspondence on exact support"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry008
