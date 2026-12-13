import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry006
def group := "SECX"
def slug := "pseudorandom-generator-support-correspondence"
def observed : Bool := SecurityObservations.observation 6
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-PSEUDORANDOM-GENERATOR-006"
  title := "Pseudorandom generator support correspondence"
  statement := "A pseudorandom generator expands a smaller seed support into a registered output support whose observer relation is compared with complete uniform support under an exact resource class; support omission is never called randomness."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-SECURITY-DEFINITION-001", "SFT-COMP-SECX-HARD-CORE-BOUNDARY-005"]
  generationRule := "Generate the complete eight-axis SECX-006 product before observation access."
  grammarBoundary := "Every positive finite SECX-006 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "seed-to-expanded-support-relation"
  exactResult := "SECX-006 uniquely retains seed-to-expanded-support-relation, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A pseudorandom generator expands a smaller seed support into a registered output support whose observer relation is compared with complete uniform support under an exact resource class; support omission is never called randomness.", "pseudorandom_generator"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","pseudorandom_generator",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns pseudorandom generator support correspondence and forbids omission or duplicate ownership."
  derivation := "A pseudorandom generator expands a smaller seed support into a registered output support whose observer relation is compared with complete uniform support under an exact resource class; support omission is never called randomness."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["pseudorandom generator support correspondence"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry006
