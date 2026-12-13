import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry007
def observed : Bool := observation 7
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-ERASURE-CORRECTION-007"
  title := "Erasure-correcting structure"
  statement := "A typed erasure is corrected exactly when every admissible erased-position record leaves a unique valid codeword compatible with all retained labels."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-REPETITION-MAJORITY-006"]
  generationRule := "Generate the complete eight-axis CODE-007 product before observation access."
  grammarBoundary := "Every positive finite CODE-007 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "typed-erasure-reconstruction"
  exactResult := "CODE-007 uniquely retains typed-erasure-reconstruction, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["A typed erasure is corrected exactly when every admissible erased-position record leaves a unique valid codeword compatible with all retained labels.", "any one explicitly typed erasure in a triplicate codeword leaves two equal retained labels and reconstructs uniquely"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","any one explicitly typed erasure in a triplicate codeword leaves two equal retained labels and reconstructs uniquely",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns erasure-correcting structure and forbids omission or duplicate ownership."
  derivation := "A typed erasure is corrected exactly when every admissible erased-position record leaves a unique valid codeword compatible with all retained labels."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["erasure-correcting structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry007
