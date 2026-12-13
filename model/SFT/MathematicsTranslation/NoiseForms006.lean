import SFT.MathematicsTranslation.NoiseFormsCommon
namespace SFT.MathematicsTranslation.NoiseForms.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-NOISE-LOCALIZATION-006"
  title := "Error localization condition"
  statement := "An error is localized exactly when the retained source/image comparison or syndrome relation identifies one changed-position set among the complete registered mask support."
  dependencies := ["SFT-INFO-CHAN-COMPLETENESS-018", "SFT-INFO-NOISE-DETECTION-005"]
  generationRule := "Generate the complete eight-axis NOISE-006 product before observation access."
  grammarBoundary := "Every positive finite NOISE-006 source, image, action mask, predecessor class, budget and registered successor boundary."
  dimensions := dimensions "unique-changed-position-record"
  exactResult := "NOISE-006 uniquely retains unique-changed-position-record, complete error custody, root forcing, post-registry observation and no extra rule."
  laws := ["An error is localized exactly when the retained source/image comparison or syndrome relation identifies one changed-position set among the complete registered mask support.", "each single-change image retains one exact changed position"]
  inductionBase := "The least noise relation contains one source under identity action with structural empty-One mismatch and one predecessor."
  inductionStep := "Appending one position, action, source or budget unit preserves prior traces and generates every new mask and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, stochastic noise distribution, fitted error rate or target outcome selects the result", "host 0 denotes structural absence or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no hidden predecessor, sampled mask family, likelihood choice or nearest-neighbor assumption", "no physical noise mechanism imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","each single-change image retains one exact changed position",observed⟩, ⟨"complete-noise-census","Every source, image, mask, changed position, predecessor and budget row is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns error localization condition and forbids omission or duplicate ownership."
  derivation := "An error is localized exactly when the retained source/image comparison or syndrome relation identifies one changed-position set among the complete registered mask support."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact noise witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite error grammar; physical noise mechanisms and unregistered asymptotic frequencies remain explicit boundaries."
  correspondenceTerms := ["error localization condition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.NoiseForms.Entry006
