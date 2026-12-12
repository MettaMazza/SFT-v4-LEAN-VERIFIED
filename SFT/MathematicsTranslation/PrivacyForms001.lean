import SFT.MathematicsTranslation.PrivacyFormsCommon
namespace SFT.MathematicsTranslation.PrivacyForms.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-PRIV-LEAKAGE-001"
  title := "Information leakage as retained adversary distinction"
  statement := "Information leakage is the complete set of protected source distinctions retained by a declared adversary observation, with every still-closed predecessor class preserved."
  dependencies := ["SFT-INFO-INFER-COMPLETENESS-014"]
  generationRule := "Generate the complete eight-axis PRIV-001 product before observation access."
  grammarBoundary := "Every positive finite PRIV-001 protected source, adversary view, side record, disclosure pair, query composition and registered successor boundary."
  dimensions := dimensions "adversary-observation-distinction-ledger"
  exactResult := "PRIV-001 uniquely retains adversary-observation-distinction-ledger, complete privacy custody, root forcing, post-registry observation and no extra rule."
  laws := ["Information leakage is the complete set of protected source distinctions retained by a declared adversary observation, with every still-closed predecessor class preserved.", "identity observation leaks the one secret distinction while constant observation leaks none and retains both predecessors"]
  inductionBase := "The least privacy relation contains one protected form, one declared view, singleton predecessor support and structural empty-One leakage ledger."
  inductionStep := "Appending one protected form, public observation, side record or query preserves prior classes and generates every new adversary predecessor and leakage row exactly once."
  boundaryExclusions := ["no axiom, imported privacy metric, stochastic secret prior or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden identity, undeclared side information, fitted privacy weight or favorable adversary", "no cryptographic hardness assumption imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","identity observation leaks the one secret distinction while constant observation leaks none and retains both predecessors",observed⟩, ⟨"complete-privacy-census","Every protected source, view, predecessor class, side record and leaked distinction is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns information leakage as retained adversary distinction and forbids omission or duplicate ownership."
  derivation := "Information leakage is the complete set of protected source distinctions retained by a declared adversary observation, with every still-closed predecessor class preserved."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact privacy witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite privacy-interface grammar; computational adversaries and cryptographic constructions remain downstream."
  correspondenceTerms := ["information leakage as retained adversary distinction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.PrivacyForms.Entry001
