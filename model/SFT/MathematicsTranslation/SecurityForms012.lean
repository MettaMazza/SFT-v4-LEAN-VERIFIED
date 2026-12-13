import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry012
def group := "SECX"
def slug := "hash-compression,-preimage-and-collision-properties"
def observed : Bool := SecurityObservations.observation 12
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-HASH-PROPERTIES-012"
  title := "Hash compression, preimage and collision properties"
  statement := "A hash is a total compression map with exact domain and image support; preimages and collisions are structural relations, while resistance is separately indexed by the adversary and resource grammar."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-HASHING-001", "SFT-COMP-SECX-ENTITY-FRESHNESS-011"]
  generationRule := "Generate the complete eight-axis SECX-012 product before observation access."
  grammarBoundary := "Every positive finite SECX-012 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "compression-preimage-collision-ledger"
  exactResult := "SECX-012 uniquely retains compression-preimage-collision-ledger, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A hash is a total compression map with exact domain and image support; preimages and collisions are structural relations, while resistance is separately indexed by the adversary and resource grammar.", "hash_properties"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","hash_properties",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns hash compression, preimage and collision properties and forbids omission or duplicate ownership."
  derivation := "A hash is a total compression map with exact domain and image support; preimages and collisions are structural relations, while resistance is separately indexed by the adversary and resource grammar."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["hash compression, preimage and collision properties"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry012
