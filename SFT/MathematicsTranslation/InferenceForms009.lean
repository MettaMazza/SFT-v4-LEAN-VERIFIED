import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-STRUCTURAL-THRESHOLD-009"
  title := "Decision threshold without fitted scalar"
  statement := "The parameter-free decision boundary is structural: decide only at a singleton compatible class, otherwise retain every alternative."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-LIKELIHOOD-CORRESPONDENCE-008"]
  generationRule := "Generate the complete eight-axis INFER-009 product before observation access."
  grammarBoundary := "Every positive finite INFER-009 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "singleton-structural-decision-boundary"
  exactResult := "INFER-009 uniquely retains singleton-structural-decision-boundary, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["The parameter-free decision boundary is structural: decide only at a singleton compatible class, otherwise retain every alternative.", "the decision boundary is structural singleton support: eA remains unresolved and eB decides h2"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the decision boundary is structural singleton support: eA remains unresolved and eB decides h2",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns decision threshold without fitted scalar and forbids omission or duplicate ownership."
  derivation := "The parameter-free decision boundary is structural: decide only at a singleton compatible class, otherwise retain every alternative."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["decision threshold without fitted scalar"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry009
