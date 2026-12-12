import SFT.MathematicsTranslation.PrivacyFormsCommon
namespace SFT.MathematicsTranslation.PrivacyForms.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-PRIV-PERFECT-SECRECY-002"
  title := "Perfect secrecy correspondence"
  statement := "Perfect-secrecy correspondence holds when every public observation has the same complete secret predecessor support; no probability distribution is required for the support law."
  dependencies := ["SFT-INFO-INFER-COMPLETENESS-014", "SFT-INFO-PRIV-LEAKAGE-001"]
  generationRule := "Generate the complete eight-axis PRIV-002 product before observation access."
  grammarBoundary := "Every positive finite PRIV-002 protected source, adversary view, side record, disclosure pair, query composition and registered successor boundary."
  dimensions := dimensions "secret-independent-observation-support"
  exactResult := "PRIV-002 uniquely retains secret-independent-observation-support, complete privacy custody, root forcing, post-registry observation and no extra rule."
  laws := ["Perfect-secrecy correspondence holds when every public observation has the same complete secret predecessor support; no probability distribution is required for the support law.", "for either ciphertext the complete held-key support retains both possible secrets exactly"]
  inductionBase := "The least privacy relation contains one protected form, one declared view, singleton predecessor support and structural empty-One leakage ledger."
  inductionStep := "Appending one protected form, public observation, side record or query preserves prior classes and generates every new adversary predecessor and leakage row exactly once."
  boundaryExclusions := ["no axiom, imported privacy metric, stochastic secret prior or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden identity, undeclared side information, fitted privacy weight or favorable adversary", "no cryptographic hardness assumption imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","for either ciphertext the complete held-key support retains both possible secrets exactly",observed⟩, ⟨"complete-privacy-census","Every protected source, view, predecessor class, side record and leaked distinction is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns perfect secrecy correspondence and forbids omission or duplicate ownership."
  derivation := "Perfect-secrecy correspondence holds when every public observation has the same complete secret predecessor support; no probability distribution is required for the support law."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact privacy witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite privacy-interface grammar; computational adversaries and cryptographic constructions remain downstream."
  correspondenceTerms := ["perfect secrecy correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.PrivacyForms.Entry002
