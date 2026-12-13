import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry011
def group := "SECX"
def slug := "entity-authentication-and-freshness"
def observed : Bool := SecurityObservations.observation 11
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-ENTITY-FRESHNESS-011"
  title := "Entity authentication and freshness"
  statement := "Entity authentication binds identity to a fresh retained challenge and verified response; replayed, absent or duplicated freshness records cannot establish a new session."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-AUTHENTICATION-001", "SFT-COMP-SECX-MESSAGE-AUTHENTICATION-010"]
  generationRule := "Generate the complete eight-axis SECX-011 product before observation access."
  grammarBoundary := "Every positive finite SECX-011 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "fresh-challenge-authentication"
  exactResult := "SECX-011 uniquely retains fresh-challenge-authentication, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Entity authentication binds identity to a fresh retained challenge and verified response; replayed, absent or duplicated freshness records cannot establish a new session.", "entity_freshness"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","entity_freshness",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns entity authentication and freshness and forbids omission or duplicate ownership."
  derivation := "Entity authentication binds identity to a fresh retained challenge and verified response; replayed, absent or duplicated freshness records cannot establish a new session."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["entity authentication and freshness"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry011
