import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry002
def observed : Bool := observation 2
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-SEPARATION-CORRECTION-002"
  title := "Minimum separation and correctability"
  statement := "Minimum code separation is the least exact changed-position count among distinct valid words; radius-bounded correction is unique exactly when every received support cell has at most one valid predecessor."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-INJECTIVE-REPRESENTATION-001"]
  generationRule := "Generate the complete eight-axis CODE-002 product before observation access."
  grammarBoundary := "Every positive finite CODE-002 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "minimum-separation-correction-ledger"
  exactResult := "CODE-002 uniquely retains minimum-separation-correction-ledger, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["Minimum code separation is the least exact changed-position count among distinct valid words; radius-bounded correction is unique exactly when every received support cell has at most one valid predecessor.", "the repetition code has minimum separation three, uniquely correcting every received word at positive radius one"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the repetition code has minimum separation three, uniquely correcting every received word at positive radius one",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns minimum separation and correctability and forbids omission or duplicate ownership."
  derivation := "Minimum code separation is the least exact changed-position count among distinct valid words; radius-bounded correction is unique exactly when every received support cell has at most one valid predecessor."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["minimum separation and correctability"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry002
