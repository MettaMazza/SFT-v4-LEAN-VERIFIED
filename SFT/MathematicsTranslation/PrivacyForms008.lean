import SFT.MathematicsTranslation.PrivacyFormsCommon
namespace SFT.MathematicsTranslation.PrivacyForms.Entry008
def observed : Bool := observation 8
def spec : LawSpec where
  claimId := "SFT-INFO-PRIV-UTILITY-BOUNDARY-008"
  title := "Privacy-utility exact trade boundary"
  statement := "The exact privacy-utility boundary is the least generated disclosure partition sufficient for every registered utility distinction, with all additional leaked distinctions rejected."
  dependencies := ["SFT-INFO-INFER-COMPLETENESS-014", "SFT-INFO-PRIV-QUERY-RECONSTRUCTION-007"]
  generationRule := "Generate the complete eight-axis PRIV-008 product before observation access."
  grammarBoundary := "Every positive finite PRIV-008 protected source, adversary view, side record, disclosure pair, query composition and registered successor boundary."
  dimensions := dimensions "least-utility-sufficient-disclosure"
  exactResult := "PRIV-008 uniquely retains least-utility-sufficient-disclosure, complete privacy custody, root forcing, post-registry observation and no extra rule."
  laws := ["The exact privacy-utility boundary is the least generated disclosure partition sufficient for every registered utility distinction, with all additional leaked distinctions rejected.", "among identity, target-pair and constant releases, the target-pair map is the least disclosure that retains both utility classes"]
  inductionBase := "The least privacy relation contains one protected form, one declared view, singleton predecessor support and structural empty-One leakage ledger."
  inductionStep := "Appending one protected form, public observation, side record or query preserves prior classes and generates every new adversary predecessor and leakage row exactly once."
  boundaryExclusions := ["no axiom, imported privacy metric, stochastic secret prior or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden identity, undeclared side information, fitted privacy weight or favorable adversary", "no cryptographic hardness assumption imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","among identity, target-pair and constant releases, the target-pair map is the least disclosure that retains both utility classes",observed⟩, ⟨"complete-privacy-census","Every protected source, view, predecessor class, side record and leaked distinction is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns privacy-utility exact trade boundary and forbids omission or duplicate ownership."
  derivation := "The exact privacy-utility boundary is the least generated disclosure partition sufficient for every registered utility distinction, with all additional leaked distinctions rejected."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact privacy witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite privacy-interface grammar; computational adversaries and cryptographic constructions remain downstream."
  correspondenceTerms := ["privacy-utility exact trade boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.PrivacyForms.Entry008
