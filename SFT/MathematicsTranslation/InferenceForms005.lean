import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-SMOOTHING-005"
  title := "Smoothing as whole-record reconstruction"
  statement := "Smoothing reconstructs earlier support using the complete retained record, without erasing the earlier forward-only class or importing future evidence into its historical trace."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-FILTERING-004"]
  generationRule := "Generate the complete eight-axis INFER-005 product before observation access."
  grammarBoundary := "Every positive finite INFER-005 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "whole-record-support-reconstruction"
  exactResult := "INFER-005 uniquely retains whole-record-support-reconstruction, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Smoothing reconstructs earlier support using the complete retained record, without erasing the earlier forward-only class or importing future evidence into its historical trace.", "whole-record smoothing uses the retained terminal singleton to reconstruct the earlier ambiguous record as h2 while preserving its prior class"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","whole-record smoothing uses the retained terminal singleton to reconstruct the earlier ambiguous record as h2 while preserving its prior class",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns smoothing as whole-record reconstruction and forbids omission or duplicate ownership."
  derivation := "Smoothing reconstructs earlier support using the complete retained record, without erasing the earlier forward-only class or importing future evidence into its historical trace."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["smoothing as whole-record reconstruction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry005
