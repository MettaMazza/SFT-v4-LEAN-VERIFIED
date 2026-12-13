import SFT.MathematicsTranslation.InferenceFormsCommon
namespace SFT.MathematicsTranslation.InferenceForms.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-INFO-INFER-SEQUENTIAL-STOPPING-012"
  title := "Sequential detection and stopping boundary"
  statement := "Sequential detection stops at the first retained evidence prefix that forces the registered decision and records every earlier nonterminal prefix."
  dependencies := ["SFT-INFO-RETR-COMPLETENESS-012", "SFT-INFO-INFER-IDENTIFIABILITY-011"]
  generationRule := "Generate the complete eight-axis INFER-012 product before observation access."
  grammarBoundary := "Every positive finite INFER-012 hypothesis, evidence item, observation class, decision row, error row and registered successor boundary."
  dimensions := dimensions "first-forced-decision-stopping-record"
  exactResult := "INFER-012 uniquely retains first-forced-decision-stopping-record, complete inference custody, root forcing, post-registry observation and no extra rule."
  laws := ["Sequential detection stops at the first retained evidence prefix that forces the registered decision and records every earlier nonterminal prefix.", "sequential detection does not stop at the two-member first record and stops exactly at the second singleton record"]
  inductionBase := "The least inference record contains one hypothesis, one compatible evidence form, singleton decision and identity trace."
  inductionStep := "Appending one hypothesis, evidence item, observation class, sensor or record step preserves prior supports and generates every new compatibility cell exactly once."
  boundaryExclusions := ["no axiom, imported prior distribution, fitted likelihood or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden hypothesis, favorable evidence sample, fitted decision threshold or erased error class", "no learning objective, semantic meaning or physical sensor law imported into this owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","sequential detection does not stop at the two-member first record and stops exactly at the second singleton record",observed⟩, ⟨"complete-inference-census","Every hypothesis, evidence record, support class, decision and error row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns sequential detection and stopping boundary and forbids omission or duplicate ownership."
  derivation := "Sequential detection stops at the first retained evidence prefix that forces the registered decision and records every earlier nonterminal prefix."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact inference witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite inference grammar; stochastic priors, learned models and unregistered infinite observation limits remain explicit boundaries."
  correspondenceTerms := ["sequential detection and stopping boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.InferenceForms.Entry012
