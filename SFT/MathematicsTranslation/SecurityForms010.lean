import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry010
def group := "SECX"
def slug := "message-authentication-and-integrity"
def observed : Bool := SecurityObservations.observation 10
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-MESSAGE-AUTHENTICATION-010"
  title := "Message authentication and integrity"
  statement := "Message authentication accepts every honestly keyed message-tag pair and rejects every generated unauthorized alteration within the declared adversary support; integrity never follows from secrecy alone."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-INTEGRITY-001", "SFT-COMP-SECX-PUBLIC-KEY-BOUNDARY-009"]
  generationRule := "Generate the complete eight-axis SECX-010 product before observation access."
  grammarBoundary := "Every positive finite SECX-010 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "keyed-integrity-verification"
  exactResult := "SECX-010 uniquely retains keyed-integrity-verification, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Message authentication accepts every honestly keyed message-tag pair and rejects every generated unauthorized alteration within the declared adversary support; integrity never follows from secrecy alone.", "authentication_integrity"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","authentication_integrity",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns message authentication and integrity and forbids omission or duplicate ownership."
  derivation := "Message authentication accepts every honestly keyed message-tag pair and rejects every generated unauthorized alteration within the declared adversary support; integrity never follows from secrecy alone."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["message authentication and integrity"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry010
