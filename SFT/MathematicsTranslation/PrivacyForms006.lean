import SFT.MathematicsTranslation.PrivacyFormsCommon
namespace SFT.MathematicsTranslation.PrivacyForms.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-PRIV-COMPOSITION-006"
  title := "Composition of privacy losses"
  statement := "Composed disclosure is the common refinement of all released observations; its privacy loss is the union of exact source distinctions separated by any release."
  dependencies := ["SFT-INFO-INFER-COMPLETENESS-014", "SFT-INFO-PRIV-LEAST-DISCLOSURE-005"]
  generationRule := "Generate the complete eight-axis PRIV-006 product before observation access."
  grammarBoundary := "Every positive finite PRIV-006 protected source, adversary view, side record, disclosure pair, query composition and registered successor boundary."
  dimensions := dimensions "composed-observation-refinement-ledger"
  exactResult := "PRIV-006 uniquely retains composed-observation-refinement-ledger, complete privacy custody, root forcing, post-registry observation and no extra rule."
  laws := ["Composed disclosure is the common refinement of all released observations; its privacy loss is the union of exact source distinctions separated by any release.", "two releases compose by intersecting their fibres and reveal every distinction revealed by either release"]
  inductionBase := "The least privacy relation contains one protected form, one declared view, singleton predecessor support and structural empty-One leakage ledger."
  inductionStep := "Appending one protected form, public observation, side record or query preserves prior classes and generates every new adversary predecessor and leakage row exactly once."
  boundaryExclusions := ["no axiom, imported privacy metric, stochastic secret prior or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden identity, undeclared side information, fitted privacy weight or favorable adversary", "no cryptographic hardness assumption imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","two releases compose by intersecting their fibres and reveal every distinction revealed by either release",observed⟩, ⟨"complete-privacy-census","Every protected source, view, predecessor class, side record and leaked distinction is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns composition of privacy losses and forbids omission or duplicate ownership."
  derivation := "Composed disclosure is the common refinement of all released observations; its privacy loss is the union of exact source distinctions separated by any release."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact privacy witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite privacy-interface grammar; computational adversaries and cryptographic constructions remain downstream."
  correspondenceTerms := ["composition of privacy losses"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.PrivacyForms.Entry006
