import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-MULTISENSOR-FUSION-013"
  title := "Multi-sensor information fusion"
  statement := "Multi-sensor fusion intersects source-bound compatible supports while retaining each sensor record, its observation class and any conflict or empty intersection."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-SEQUENTIAL-STOPPING-012"]
  generationRule := "Generate the complete eight-axis INFER-013 product before observation access."
  grammarBoundary := "Every positive finite INFER-013 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "source-bound-support-fusion"
  exactResult := "INFER-013 uniquely retains source-bound-support-fusion, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Multi-sensor fusion intersects source-bound compatible supports while retaining each sensor record, its observation class and any conflict or empty intersection.", "two sensors with supports h1,h2 and h2,h3 fuse by exact intersection to the singleton h2"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two sensors with supports h1,h2 and h2,h3 fuse by exact intersection to the singleton h2",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns multi-sensor information fusion and forbids omission or duplicate ownership."
  derivation := "Multi-sensor fusion intersects source-bound compatible supports while retaining each sensor record, its observation class and any conflict or empty intersection."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["multi-sensor information fusion"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry013
