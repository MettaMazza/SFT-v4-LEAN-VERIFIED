import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-ESTIMATION-003"
  title := "Estimation as retained representative selection"
  statement := "Estimation selects a representative only when the declared loss-free relation forces one member; otherwise the complete compatible class remains unresolved."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-DETECTION-002"]
  generationRule := "Generate the complete eight-axis INFER-003 product before observation access."
  grammarBoundary := "Every positive finite INFER-003 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "unique-or-unresolved-representative"
  exactResult := "INFER-003 uniquely retains unique-or-unresolved-representative, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Estimation selects a representative only when the declared loss-free relation forces one member; otherwise the complete compatible class remains unresolved.", "representative selection returns h2 only for singleton support and retains a two-member unresolved class otherwise"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","representative selection returns h2 only for singleton support and retains a two-member unresolved class otherwise",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns estimation as retained representative selection and forbids omission or duplicate ownership."
  derivation := "Estimation selects a representative only when the declared loss-free relation forces one member; otherwise the complete compatible class remains unresolved."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["estimation as retained representative selection"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry003
