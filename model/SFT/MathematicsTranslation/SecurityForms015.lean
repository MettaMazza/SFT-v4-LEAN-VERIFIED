import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry015
def group := "SECX"
def slug := "key-establishment-and-authenticated-exchange"
def observed : Bool := SecurityObservations.observation 15
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-KEY-ESTABLISHMENT-015"
  title := "Key establishment and authenticated exchange"
  statement := "Key establishment yields matching retained session keys from authenticated local traces; transcript exposure, freshness, identity and active-adversary capabilities remain explicit inputs to the security relation."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-AUTHENTICATION-001", "SFT-COMP-SECX-DIGITAL-SIGNATURE-014"]
  generationRule := "Generate the complete eight-axis SECX-015 product before observation access."
  grammarBoundary := "Every positive finite SECX-015 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "authenticated-shared-key-transcript"
  exactResult := "SECX-015 uniquely retains authenticated-shared-key-transcript, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Key establishment yields matching retained session keys from authenticated local traces; transcript exposure, freshness, identity and active-adversary capabilities remain explicit inputs to the security relation.", "key_establishment"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","key_establishment",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns key establishment and authenticated exchange and forbids omission or duplicate ownership."
  derivation := "Key establishment yields matching retained session keys from authenticated local traces; transcript exposure, freshness, identity and active-adversary capabilities remain explicit inputs to the security relation."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["key establishment and authenticated exchange"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry015
