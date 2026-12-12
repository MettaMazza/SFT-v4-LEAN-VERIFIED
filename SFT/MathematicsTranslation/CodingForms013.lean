import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry013
def observed : Bool := observation 13
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-SPARSE-CHECK-013"
  title := "Sparse-check code correspondence"
  statement := "Sparse-check correspondence is a bipartite held-coordinate/check relation with explicit finite incidence support; accepted words satisfy every retained local check."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-PRODUCT-CONCATENATED-012"]
  generationRule := "Generate the complete eight-axis CODE-013 product before observation access."
  grammarBoundary := "Every positive finite CODE-013 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "sparse-held-coordinate-check-graph"
  exactResult := "CODE-013 uniquely retains sparse-held-coordinate-check-graph, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["Sparse-check correspondence is a bipartite held-coordinate/check relation with explicit finite incidence support; accepted words satisfy every retained local check.", "three sparse pair checks each touch two coordinates and accept exactly the two width-three repetition codewords"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","three sparse pair checks each touch two coordinates and accept exactly the two width-three repetition codewords",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns sparse-check code correspondence and forbids omission or duplicate ownership."
  derivation := "Sparse-check correspondence is a bipartite held-coordinate/check relation with explicit finite incidence support; accepted words satisfy every retained local check."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["sparse-check code correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry013
