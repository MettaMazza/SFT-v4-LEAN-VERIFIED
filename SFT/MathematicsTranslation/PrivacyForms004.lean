import SFT.MathematicsTranslation.PrivacyFormsCommon
namespace SFT.MathematicsTranslation.PrivacyForms.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-PRIV-ANONYMITY-004"
  title := "Anonymity and indistinguishability classes"
  statement := "An anonymity class is the complete set of identities with one adversary-visible observation; class membership is observation-relative and source identities remain retained."
  dependencies := ["SFT-INFO-INFER-COMPLETENESS-014", "SFT-INFO-PRIV-SIDE-INFORMATION-003"]
  generationRule := "Generate the complete eight-axis PRIV-004 product before observation access."
  grammarBoundary := "Every positive finite PRIV-004 protected source, adversary view, side record, disclosure pair, query composition and registered successor boundary."
  dimensions := dimensions "complete-adversary-equivalence-classes"
  exactResult := "PRIV-004 uniquely retains complete-adversary-equivalence-classes, complete privacy custody, root forcing, post-registry observation and no extra rule."
  laws := ["An anonymity class is the complete set of identities with one adversary-visible observation; class membership is observation-relative and source identities remain retained.", "a constant public label places three identities in one anonymity class while a role label separates exactly two classes"]
  inductionBase := "The least privacy relation contains one protected form, one declared view, singleton predecessor support and structural empty-One leakage ledger."
  inductionStep := "Appending one protected form, public observation, side record or query preserves prior classes and generates every new adversary predecessor and leakage row exactly once."
  boundaryExclusions := ["no axiom, imported privacy metric, stochastic secret prior or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden identity, undeclared side information, fitted privacy weight or favorable adversary", "no cryptographic hardness assumption imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a constant public label places three identities in one anonymity class while a role label separates exactly two classes",observed⟩, ⟨"complete-privacy-census","Every protected source, view, predecessor class, side record and leaked distinction is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns anonymity and indistinguishability classes and forbids omission or duplicate ownership."
  derivation := "An anonymity class is the complete set of identities with one adversary-visible observation; class membership is observation-relative and source identities remain retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact privacy witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite privacy-interface grammar; computational adversaries and cryptographic constructions remain downstream."
  correspondenceTerms := ["anonymity and indistinguishability classes"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.PrivacyForms.Entry004
