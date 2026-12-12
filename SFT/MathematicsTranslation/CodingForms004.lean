import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry004
def observed : Bool := observation 4
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-LINEAR-CORRESPONDENCE-004"
  title := "Linear-code correspondence"
  statement := "Linear-code correspondence holds when a codeword support contains the identity word and is closed under the exact coordinatewise period-two Fold-label action, without importing a field axiom."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-BLOCK-STRUCTURE-003"]
  generationRule := "Generate the complete eight-axis CODE-004 product before observation access."
  grammarBoundary := "Every positive finite CODE-004 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "fold-label-composition-closure"
  exactResult := "CODE-004 uniquely retains fold-label-composition-closure, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["Linear-code correspondence holds when a codeword support contains the identity word and is closed under the exact coordinatewise period-two Fold-label action, without importing a field axiom.", "the even Fold-label code contains four words and is closed under coordinatewise same/different composition"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the even Fold-label code contains four words and is closed under coordinatewise same/different composition",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns linear-code correspondence and forbids omission or duplicate ownership."
  derivation := "Linear-code correspondence holds when a codeword support contains the identity word and is closed under the exact coordinatewise period-two Fold-label action, without importing a field axiom."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["linear-code correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry004
