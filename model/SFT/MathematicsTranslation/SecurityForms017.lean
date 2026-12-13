import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry017
def group := "SECX"
def slug := "proof-of-knowledge-and-extractor-boundary"
def observed : Bool := SecurityObservations.observation 17
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-PROOF-KNOWLEDGE-017"
  title := "Proof of knowledge and extractor boundary"
  statement := "A proof of knowledge accepts only with a relation witness and an extractor that reconstructs one witness from the complete registered response structure; one favorable transcript is insufficient."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-PROOF-KNOWLEDGE-001", "SFT-COMP-SECX-SECRET-SHARING-016"]
  generationRule := "Generate the complete eight-axis SECX-017 product before observation access."
  grammarBoundary := "Every positive finite SECX-017 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "dual-challenge-extraction-boundary"
  exactResult := "SECX-017 uniquely retains dual-challenge-extraction-boundary, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A proof of knowledge accepts only with a relation witness and an extractor that reconstructs one witness from the complete registered response structure; one favorable transcript is insufficient.", "proof_of_knowledge"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","proof_of_knowledge",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns proof of knowledge and extractor boundary and forbids omission or duplicate ownership."
  derivation := "A proof of knowledge accepts only with a relation witness and an extractor that reconstructs one witness from the complete registered response structure; one favorable transcript is insufficient."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["proof of knowledge and extractor boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry017
