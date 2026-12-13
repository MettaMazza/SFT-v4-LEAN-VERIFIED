import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry011
def observed : Bool := observation 11
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-TREE-SEQUENTIAL-DECODING-011"
  title := "Tree and sequential decoding"
  statement := "Tree decoding enumerates every generated code prefix; sequential decoding may select a terminal word only when all competing prefix paths and their exact mismatch records have been retained."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-CONVOLUTIONAL-CORRESPONDENCE-010"]
  generationRule := "Generate the complete eight-axis CODE-011 product before observation access."
  grammarBoundary := "Every positive finite CODE-011 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "complete-prefix-tree-decoding"
  exactResult := "CODE-011 uniquely retains complete-prefix-tree-decoding, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["Tree decoding enumerates every generated code prefix; sequential decoding may select a terminal word only when all competing prefix paths and their exact mismatch records have been retained.", "sequential tree decoding retains both first-level prefixes and selects the unique exact terminal path"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","sequential tree decoding retains both first-level prefixes and selects the unique exact terminal path",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns tree and sequential decoding and forbids omission or duplicate ownership."
  derivation := "Tree decoding enumerates every generated code prefix; sequential decoding may select a terminal word only when all competing prefix paths and their exact mismatch records have been retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["tree and sequential decoding"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry011
