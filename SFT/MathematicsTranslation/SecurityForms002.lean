import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry002
def group := "SECX"
def slug := "information-theoretic-secrecy"
def observed : Bool := SecurityObservations.observation 2
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-INFORMATION-THEORETIC-SECRECY-002"
  title := "Information-theoretic secrecy"
  statement := "Information-theoretic secrecy holds exactly when every protected message induces the same complete adversarial observation support with equal retained branch multiplicities, independent of computational limits."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-SECRECY-001", "SFT-COMP-SECX-ADVERSARY-DEFINITION-001"]
  generationRule := "Generate the complete eight-axis SECX-002 product before observation access."
  grammarBoundary := "Every positive finite SECX-002 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "equal-ciphertext-support-secrecy"
  exactResult := "SECX-002 uniquely retains equal-ciphertext-support-secrecy, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Information-theoretic secrecy holds exactly when every protected message induces the same complete adversarial observation support with equal retained branch multiplicities, independent of computational limits.", "information_theoretic_secrecy"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","information_theoretic_secrecy",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns information-theoretic secrecy and forbids omission or duplicate ownership."
  derivation := "Information-theoretic secrecy holds exactly when every protected message induces the same complete adversarial observation support with equal retained branch multiplicities, independent of computational limits."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["information-theoretic secrecy"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry002
