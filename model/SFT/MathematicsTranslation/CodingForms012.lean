import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry012
def observed : Bool := observation 12
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-PRODUCT-CONCATENATED-012"
  title := "Product and concatenated codes"
  statement := "Product coding generates the complete ordered row-column support and concatenation composes injective encoders while retaining each component boundary, width and decoder trace."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-TREE-SEQUENTIAL-DECODING-011"]
  generationRule := "Generate the complete eight-axis CODE-012 product before observation access."
  grammarBoundary := "Every positive finite CODE-012 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "product-concatenated-code-composition"
  exactResult := "CODE-012 uniquely retains product-concatenated-code-composition, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["Product coding generates the complete ordered row-column support and concatenation composes injective encoders while retaining each component boundary, width and decoder trace.", "product repetition forms a two-by-three constant-label array and concatenation maps each source to six retained labels"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","product repetition forms a two-by-three constant-label array and concatenation maps each source to six retained labels",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns product and concatenated codes and forbids omission or duplicate ownership."
  derivation := "Product coding generates the complete ordered row-column support and concatenation composes injective encoders while retaining each component boundary, width and decoder trace."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["product and concatenated codes"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry012
