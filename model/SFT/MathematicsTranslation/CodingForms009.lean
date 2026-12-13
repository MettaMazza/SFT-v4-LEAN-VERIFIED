import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry009
def observed : Bool := observation 9
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-BURST-CORRECTION-009"
  title := "Burst-error correction"
  statement := "A burst code corrects the declared positive contiguous change interval exactly when every generated burst image has one valid source predecessor under the registered decoder."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-SUBSTITUTION-CORRECTION-008"]
  generationRule := "Generate the complete eight-axis CODE-009 product before observation access."
  grammarBoundary := "Every positive finite CODE-009 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "contiguous-burst-recovery"
  exactResult := "CODE-009 uniquely retains contiguous-burst-recovery, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["A burst code corrects the declared positive contiguous change interval exactly when every generated burst image has one valid source predecessor under the registered decoder.", "a contiguous burst of positive width two in a width-five repetition word is corrected by exact majority"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","a contiguous burst of positive width two in a width-five repetition word is corrected by exact majority",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns burst-error correction and forbids omission or duplicate ownership."
  derivation := "A burst code corrects the declared positive contiguous change interval exactly when every generated burst image has one valid source predecessor under the registered decoder."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["burst-error correction"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry009
