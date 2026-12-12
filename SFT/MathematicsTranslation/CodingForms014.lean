import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry014
def observed : Bool := observation 14
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-NETWORK-014"
  title := "Network coding structure"
  statement := "Network coding assigns exact source-dependent codewords to edges and is valid only when every receiver reconstructs its demanded source distinctions from its complete incoming and side-information records."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-SPARSE-CHECK-013"]
  generationRule := "Generate the complete eight-axis CODE-014 product before observation access."
  grammarBoundary := "Every positive finite CODE-014 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "network-edge-code-custody"
  exactResult := "CODE-014 uniquely retains network-edge-code-custody, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["Network coding assigns exact source-dependent codewords to edges and is valid only when every receiver reconstructs its demanded source distinctions from its complete incoming and side-information records.", "the central same/different network label and one side label reconstruct both source labels for all four inputs"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the central same/different network label and one side label reconstruct both source labels for all four inputs",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns network coding structure and forbids omission or duplicate ownership."
  derivation := "Network coding assigns exact source-dependent codewords to edges and is valid only when every receiver reconstructs its demanded source distinctions from its complete incoming and side-information records."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["network coding structure"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry014
