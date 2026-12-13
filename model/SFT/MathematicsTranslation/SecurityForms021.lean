import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry021
def group := "SECX"
def slug := "adaptive,-concurrent-and-composable-adversaries"
def observed : Bool := SecurityObservations.observation 21
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-COMPOSABLE-ADVERSARY-021"
  title := "Adaptive, concurrent and composable adversaries"
  statement := "Adaptive, concurrent and composable security is a separate environment-indexed relation over complete interleavings and corruption times; standalone success does not silently transport to composition."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-ADVERSARIAL-001", "SFT-COMP-SECX-OBLIVIOUS-TRANSFER-020"]
  generationRule := "Generate the complete eight-axis SECX-021 product before observation access."
  grammarBoundary := "Every positive finite SECX-021 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "environment-indexed-adversary-composition"
  exactResult := "SECX-021 uniquely retains environment-indexed-adversary-composition, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Adaptive, concurrent and composable security is a separate environment-indexed relation over complete interleavings and corruption times; standalone success does not silently transport to composition.", "composable_adversary"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","composable_adversary",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns adaptive, concurrent and composable adversaries and forbids omission or duplicate ownership."
  derivation := "Adaptive, concurrent and composable security is a separate environment-indexed relation over complete interleavings and corruption times; standalone success does not silently transport to composition."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["adaptive, concurrent and composable adversaries"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry021
