import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry001
def group := "SECX"
def slug := "adversary,-view,-resource-and-success-event-definition"
def observed : Bool := SecurityObservations.observation 1
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-ADVERSARY-DEFINITION-001"
  title := "Adversary, view, resource and success-event definition"
  statement := "A security claim begins with one explicit adversarial process, its exact initial information, permitted queries, finite resources and success event; changing any coordinate creates a different claim rather than an implicit stronger result."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-ADVERSARIAL-001"]
  generationRule := "Generate the complete eight-axis SECX-001 product before observation access."
  grammarBoundary := "Every positive finite SECX-001 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "adversary-view-resource-success-ledger"
  exactResult := "SECX-001 uniquely retains adversary-view-resource-success-ledger, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A security claim begins with one explicit adversarial process, its exact initial information, permitted queries, finite resources and success event; changing any coordinate creates a different claim rather than an implicit stronger result.", "adversary_definition"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","adversary_definition",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns adversary, view, resource and success-event definition and forbids omission or duplicate ownership."
  derivation := "A security claim begins with one explicit adversarial process, its exact initial information, permitted queries, finite resources and success event; changing any coordinate creates a different claim rather than an implicit stronger result."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["adversary, view, resource and success-event definition"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry001
