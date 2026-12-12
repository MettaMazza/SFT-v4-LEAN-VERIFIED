import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry014
def group := "SECX"
def slug := "digital-signature-correctness-and-unforgeability"
def observed : Bool := SecurityObservations.observation 14
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-DIGITAL-SIGNATURE-014"
  title := "Digital signature correctness and unforgeability"
  statement := "A signature scheme retains key generation, signing and public verification correctness; unforgeability is only the exact absence of a successful fresh-message forgery in the registered adversarial resource class."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-SIGNATURE-001", "SFT-COMP-SECX-COMMITMENT-013"]
  generationRule := "Generate the complete eight-axis SECX-014 product before observation access."
  grammarBoundary := "Every positive finite SECX-014 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "verification-and-forgery-resource-ledger"
  exactResult := "SECX-014 uniquely retains verification-and-forgery-resource-ledger, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A signature scheme retains key generation, signing and public verification correctness; unforgeability is only the exact absence of a successful fresh-message forgery in the registered adversarial resource class.", "digital_signature"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","digital_signature",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns digital signature correctness and unforgeability and forbids omission or duplicate ownership."
  derivation := "A signature scheme retains key generation, signing and public verification correctness; unforgeability is only the exact absence of a successful fresh-message forgery in the registered adversarial resource class."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["digital signature correctness and unforgeability"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry014
