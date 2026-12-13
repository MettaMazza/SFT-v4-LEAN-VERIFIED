import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry001
def observed : Bool := observation 1
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-INJECTIVE-REPRESENTATION-001"
  title := "Code as injective representation relation"
  statement := "A code is a complete source-to-codeword relation that preserves every source distinction by assigning distinct generated words and retaining the inverse decoding record."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012"]
  generationRule := "Generate the complete eight-axis CODE-001 product before observation access."
  grammarBoundary := "Every positive finite CODE-001 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "complete-injective-code-relation"
  exactResult := "CODE-001 uniquely retains complete-injective-code-relation, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["A code is a complete source-to-codeword relation that preserves every source distinction by assigning distinct generated words and retaining the inverse decoding record.", "the two source forms encode injectively as two exact width-two codewords"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the two source forms encode injectively as two exact width-two codewords",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns code as injective representation relation and forbids omission or duplicate ownership."
  derivation := "A code is a complete source-to-codeword relation that preserves every source distinction by assigning distinct generated words and retaining the inverse decoding record."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["code as injective representation relation"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry001
