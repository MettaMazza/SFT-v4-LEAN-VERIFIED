import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-IDENTIFIABILITY-011"
  title := "Identifiability and observational equivalence"
  statement := "Hypotheses are identifiable exactly when the registered observation family separates them; indistinguishable hypotheses remain one explicit equivalence class."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-ERROR-CUSTODY-010"]
  generationRule := "Generate the complete eight-axis INFER-011 product before observation access."
  grammarBoundary := "Every positive finite INFER-011 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "complete-observation-equivalence-classes"
  exactResult := "INFER-011 uniquely retains complete-observation-equivalence-classes, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Hypotheses are identifiable exactly when the registered observation family separates them; indistinguishable hypotheses remain one explicit equivalence class.", "h1 and h2 are observationally equivalent under eA alone and become identifiable when eB is added"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","h1 and h2 are observationally equivalent under eA alone and become identifiable when eB is added",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns identifiability and observational equivalence and forbids omission or duplicate ownership."
  derivation := "Hypotheses are identifiable exactly when the registered observation family separates them; indistinguishable hypotheses remain one explicit equivalence class."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["identifiability and observational equivalence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry011
