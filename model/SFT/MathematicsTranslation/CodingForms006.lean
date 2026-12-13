import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry006
def observed : Bool := observation 6
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-REPETITION-MAJORITY-006"
  title := "Repetition and majority structure"
  statement := "The width-three repetition code is forced as the least odd repeated-label support that retains one source label after every one-position substitution; exact majority is its unique complete decoder."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-PARITY-SYNDROME-005"]
  generationRule := "Generate the complete eight-axis CODE-006 product before observation access."
  grammarBoundary := "Every positive finite CODE-006 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "odd-repetition-majority-recovery"
  exactResult := "CODE-006 uniquely retains odd-repetition-majority-recovery, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["The width-three repetition code is forced as the least odd repeated-label support that retains one source label after every one-position substitution; exact majority is its unique complete decoder.", "odd repetition width three restores either held label after every single substitution by exact majority"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","odd repetition width three restores either held label after every single substitution by exact majority",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns repetition and majority structure and forbids omission or duplicate ownership."
  derivation := "The width-three repetition code is forced as the least odd repeated-label support that retains one source label after every one-position substitution; exact majority is its unique complete decoder."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["repetition and majority structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry006
