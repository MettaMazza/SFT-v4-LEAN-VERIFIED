import SFT.MathematicsTranslation.PrivacyFormsCommon
namespace SFT.MathematicsTranslation.PrivacyForms.Entry003
def observed : Bool := observation 3
def spec : LawSpec where
  claimId := "SFT-INFO-PRIV-SIDE-INFORMATION-003"
  title := "Side-information and disclosure boundary"
  statement := "Side information refines adversary predecessor classes by exact intersection; every newly separated protected distinction is entered in the disclosure ledger."
  dependencies := ["SFT-INFO-INFER-COMPLETENESS-014", "SFT-INFO-PRIV-PERFECT-SECRECY-002"]
  generationRule := "Generate the complete eight-axis PRIV-003 product before observation access."
  grammarBoundary := "Every positive finite PRIV-003 protected source, adversary view, side record, disclosure pair, query composition and registered successor boundary."
  dimensions := dimensions "side-information-refined-predecessor-class"
  exactResult := "PRIV-003 uniquely retains side-information-refined-predecessor-class, complete privacy custody, root forcing, post-registry observation and no extra rule."
  laws := ["Side information refines adversary predecessor classes by exact intersection; every newly separated protected distinction is entered in the disclosure ledger.", "ciphertext alone retains two possible secrets while adding the exact key reveals one, fixing the side-information boundary"]
  inductionBase := "The least privacy relation contains one protected form, one declared view, singleton predecessor support and structural empty-One leakage ledger."
  inductionStep := "Appending one protected form, public observation, side record or query preserves prior classes and generates every new adversary predecessor and leakage row exactly once."
  boundaryExclusions := ["no axiom, imported privacy metric, stochastic secret prior or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden identity, undeclared side information, fitted privacy weight or favorable adversary", "no cryptographic hardness assumption imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","ciphertext alone retains two possible secrets while adding the exact key reveals one, fixing the side-information boundary",observed⟩, ⟨"complete-privacy-census","Every protected source, view, predecessor class, side record and leaked distinction is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns side-information and disclosure boundary and forbids omission or duplicate ownership."
  derivation := "Side information refines adversary predecessor classes by exact intersection; every newly separated protected distinction is entered in the disclosure ledger."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact privacy witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite privacy-interface grammar; computational adversaries and cryptographic constructions remain downstream."
  correspondenceTerms := ["side-information and disclosure boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.PrivacyForms.Entry003
