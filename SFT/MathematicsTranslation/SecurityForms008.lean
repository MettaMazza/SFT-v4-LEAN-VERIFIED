import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry008
def group := "SECX"
def slug := "symmetric-encryption-correctness-and-secrecy"
def observed : Bool := SecurityObservations.observation 8
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-SYMMETRIC-ENCRYPTION-008"
  title := "Symmetric encryption correctness and secrecy"
  statement := "Symmetric encryption is correct when decryption reverses every key-message encryption trace and secret only when complete ciphertext views meet the selected information-theoretic or resource-indexed definition."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-SECRECY-001", "SFT-COMP-SECX-PSEUDORANDOM-FUNCTION-007"]
  generationRule := "Generate the complete eight-axis SECX-008 product before observation access."
  grammarBoundary := "Every positive finite SECX-008 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "decrypt-encrypt-identity-and-view-secrecy"
  exactResult := "SECX-008 uniquely retains decrypt-encrypt-identity-and-view-secrecy, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Symmetric encryption is correct when decryption reverses every key-message encryption trace and secret only when complete ciphertext views meet the selected information-theoretic or resource-indexed definition.", "symmetric_encryption"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","symmetric_encryption",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns symmetric encryption correctness and secrecy and forbids omission or duplicate ownership."
  derivation := "Symmetric encryption is correct when decryption reverses every key-message encryption trace and secret only when complete ciphertext views meet the selected information-theoretic or resource-indexed definition."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["symmetric encryption correctness and secrecy"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry008
