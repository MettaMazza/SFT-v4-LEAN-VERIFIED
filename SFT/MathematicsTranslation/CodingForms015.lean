import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry015
def observed : Bool := observation 15
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-LIST-DECODING-015"
  title := "List-decoding boundary"
  statement := "List decoding returns every valid codeword within an exact registered changed-position radius; uniqueness is not asserted when the complete predecessor list has multiple members."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-NETWORK-014"]
  generationRule := "Generate the complete eight-axis CODE-015 product before observation access."
  grammarBoundary := "Every positive finite CODE-015 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "complete-radius-list-boundary"
  exactResult := "CODE-015 uniquely retains complete-radius-list-boundary, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["List decoding returns every valid codeword within an exact registered changed-position radius; uniqueness is not asserted when the complete predecessor list has multiple members.", "the received word LLR has a singleton list at radius one and both codewords at radius two"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the received word LLR has a singleton list at radius one and both codewords at radius two",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns list-decoding boundary and forbids omission or duplicate ownership."
  derivation := "List decoding returns every valid codeword within an exact registered changed-position radius; uniqueness is not asserted when the complete predecessor list has multiple members."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["list-decoding boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry015
