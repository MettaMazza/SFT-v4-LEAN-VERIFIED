import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-SUPPORT-RESTRICTION-001"
  title := "Inference as support restriction"
  statement := "Inference restricts a complete registered hypothesis support to every and only hypothesis compatible with the retained evidence record; no posterior distribution is presumed."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012"]
  generationRule := "Generate the complete eight-axis INFER-001 product before observation access."
  grammarBoundary := "Every positive finite INFER-001 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "evidence-compatible-support-restriction"
  exactResult := "INFER-001 uniquely retains evidence-compatible-support-restriction, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Inference restricts a complete registered hypothesis support to every and only hypothesis compatible with the retained evidence record; no posterior distribution is presumed.", "evidence eA restricts the complete three-hypothesis support to exactly h1 and h2"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","evidence eA restricts the complete three-hypothesis support to exactly h1 and h2",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns inference as support restriction and forbids omission or duplicate ownership."
  derivation := "Inference restricts a complete registered hypothesis support to every and only hypothesis compatible with the retained evidence record; no posterior distribution is presumed."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["inference as support restriction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry001
