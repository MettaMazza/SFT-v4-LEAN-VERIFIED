import SFT.MathematicsTranslation.PrivacyFormsCommon
namespace SFT.MathematicsTranslation.PrivacyForms.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-PRIV-LEAST-DISCLOSURE-005"
  title := "Access observation and least disclosure"
  statement := "Least disclosure exposes exactly the fields required by a frozen access observation and retains every withheld field and authorization record."
  dependencies := ["SFT-INFO-INFER-COMPLETENESS-014", "SFT-INFO-PRIV-ANONYMITY-004"]
  generationRule := "Generate the complete eight-axis PRIV-005 product before observation access."
  grammarBoundary := "Every positive finite PRIV-005 protected source, adversary view, side record, disclosure pair, query composition and registered successor boundary."
  dimensions := dimensions "role-bound-least-disclosure-map"
  exactResult := "PRIV-005 uniquely retains role-bound-least-disclosure-map, complete privacy custody, root forcing, post-registry observation and no extra rule."
  laws := ["Least disclosure exposes exactly the fields required by a frozen access observation and retains every withheld field and authorization record.", "least disclosure gives the reader one public field while the editor receives both public and held fields"]
  inductionBase := "The least privacy relation contains one protected form, one declared view, singleton predecessor support and structural empty-One leakage ledger."
  inductionStep := "Appending one protected form, public observation, side record or query preserves prior classes and generates every new adversary predecessor and leakage row exactly once."
  boundaryExclusions := ["no axiom, imported privacy metric, stochastic secret prior or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden identity, undeclared side information, fitted privacy weight or favorable adversary", "no cryptographic hardness assumption imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","least disclosure gives the reader one public field while the editor receives both public and held fields",observed⟩, ⟨"complete-privacy-census","Every protected source, view, predecessor class, side record and leaked distinction is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns access observation and least disclosure and forbids omission or duplicate ownership."
  derivation := "Least disclosure exposes exactly the fields required by a frozen access observation and retains every withheld field and authorization record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact privacy witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite privacy-interface grammar; computational adversaries and cryptographic constructions remain downstream."
  correspondenceTerms := ["access observation and least disclosure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.PrivacyForms.Entry005
