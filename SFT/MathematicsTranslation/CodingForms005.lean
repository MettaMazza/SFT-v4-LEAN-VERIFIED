import SFT.MathematicsTranslation.CodingFormsCommon
namespace SFT.MathematicsTranslation.CodingForms.Entry005
def observed : Bool := observation 5
def spec : LawSpec where
  claimId := "SFT-INFO-CODE-PARITY-SYNDROME-005"
  title := "Parity and syndrome records"
  statement := "A parity check is an exact relation among held coordinates; a syndrome is the complete ordered check-result word and localizes only distinctions separated by the complete check map."
  dependencies := ["SFT-INFO-NOISE-COMPLETENESS-012", "SFT-INFO-CODE-LINEAR-CORRESPONDENCE-004"]
  generationRule := "Generate the complete eight-axis CODE-005 product before observation access."
  grammarBoundary := "Every positive finite CODE-005 source, codeword, error mask, decoder record, resource part and registered successor boundary."
  dimensions := dimensions "complete-check-syndrome-record"
  exactResult := "CODE-005 uniquely retains complete-check-syndrome-record, complete coding custody, root forcing, post-registry observation and no extra rule."
  laws := ["A parity check is an exact relation among held coordinates; a syndrome is the complete ordered check-result word and localizes only distinctions separated by the complete check map.", "the received word RLL produces the exact adjacent-check syndrome different/same and locates the first substitution"]
  inductionBase := "The least code retains one source form, one nonempty word, identity transport and one exact inverse decoding record."
  inductionStep := "Appending one source distinction, word position, state, check or error-budget unit preserves prior rows and generates every new support and predecessor cell exactly once."
  boundaryExclusions := ["no axiom, imported coding formula, stochastic error law or target outcome selects the result", "host 0 denotes structural absence, index origin or artifact counts only and is not an SFT number object", "no negative, irrational, imaginary or floating proof scalar", "no sampled mask family, hidden codeword, likelihood decoder or fitted correction threshold", "no physical error mechanism or quantum gate law is imported into the information-law owner", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-observation","the received word RLL produces the exact adjacent-check syndrome different/same and locates the first substitution",observed⟩, ⟨"complete-code-census","Every source, codeword, mask, check, path, predecessor and resource part is retained.",observed⟩, ⟨"target-free","The survivor was frozen before result access.",true⟩]
  why := "The frozen census separately owns parity and syndrome records and forbids omission or duplicate ownership."
  derivation := "A parity check is an exact relation among held coordinates; a syndrome is the complete ordered check-result word and localizes only distinctions separated by the complete check map."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact coding witness and reject four adverse controls."
  limitations := "The claim closes the declared positive finite coding grammar; physical noise mechanisms, quantum coding dynamics and unregistered infinite limits remain explicit boundaries."
  correspondenceTerms := ["parity and syndrome records"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.CodingForms.Entry005
