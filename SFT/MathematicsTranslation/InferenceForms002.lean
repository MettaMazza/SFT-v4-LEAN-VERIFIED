import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-DETECTION-002"
  title := "Detection as observation-class decision"
  statement := "Detection assigns an observed record to a preregistered observation class by exact membership and retains unresolved classes rather than importing a fitted score."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-SUPPORT-RESTRICTION-001"]
  generationRule := "Generate the complete eight-axis INFER-002 product before observation access."
  grammarBoundary := "Every positive finite INFER-002 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "declared-observation-class-detection"
  exactResult := "INFER-002 uniquely retains declared-observation-class-detection, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Detection assigns an observed record to a preregistered observation class by exact membership and retains unresolved classes rather than importing a fitted score.", "the declared observation classes map two signal forms and one absence form without a fitted score"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the declared observation classes map two signal forms and one absence form without a fitted score",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns detection as observation-class decision and forbids omission or duplicate ownership."
  derivation := "Detection assigns an observed record to a preregistered observation class by exact membership and retains unresolved classes rather than importing a fitted score."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["detection as observation-class decision"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry002
