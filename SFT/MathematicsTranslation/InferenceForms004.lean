import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-FILTERING-004"
  title := "Filtering as sequential record update"
  statement := "Filtering is the ordered restriction of current support by each newly observed record, retaining every intermediate support and evidence identity."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-ESTIMATION-003"]
  generationRule := "Generate the complete eight-axis INFER-004 product before observation access."
  grammarBoundary := "Every positive finite INFER-004 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "ordered-evidence-support-update"
  exactResult := "INFER-004 uniquely retains ordered-evidence-support-update, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Filtering is the ordered restriction of current support by each newly observed record, retaining every intermediate support and evidence identity.", "sequential filtering retains the exact eA intermediate class then the eB singleton class"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","sequential filtering retains the exact eA intermediate class then the eB singleton class",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns filtering as sequential record update and forbids omission or duplicate ownership."
  derivation := "Filtering is the ordered restriction of current support by each newly observed record, retaining every intermediate support and evidence identity."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["filtering as sequential record update"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry004
