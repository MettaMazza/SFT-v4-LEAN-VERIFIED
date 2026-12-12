import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry010
def observed : Bool := observation 10
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-ERROR-CUSTODY-010"
  title := "False-positive and false-negative custody"
  statement := "Validation retains true-positive, false-positive, false-negative and true-negative rows separately for every registered decision and observation pair."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-STRUCTURAL-THRESHOLD-009"]
  generationRule := "Generate the complete eight-axis INFER-010 product before observation access."
  grammarBoundary := "Every positive finite INFER-010 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "complete-decision-outcome-ledger"
  exactResult := "INFER-010 uniquely retains complete-decision-outcome-ledger, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Validation retains true-positive, false-positive, false-negative and true-negative rows separately for every registered decision and observation pair.", "the complete four-case control retains one true positive, false positive, false negative and true negative"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the complete four-case control retains one true positive, false positive, false negative and true negative",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns false-positive and false-negative custody and forbids omission or duplicate ownership."
  derivation := "Validation retains true-positive, false-positive, false-negative and true-negative rows separately for every registered decision and observation pair."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["false-positive and false-negative custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry010
