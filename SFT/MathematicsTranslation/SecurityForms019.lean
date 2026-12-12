import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry019
def group := "SECX"
def slug := "secure-multiparty-computation-and-view-custody"
def observed : Bool := SecurityObservations.observation 19
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-MULTIPARTY-COMPUTATION-019"
  title := "Secure multiparty computation and view custody"
  statement := "Secure multiparty computation preserves the declared function output while each corrupted coalition view corresponds to an independently generated ideal view; inputs, outputs, leakage and corruption timing remain retained."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-MULTIPARTY-001", "SFT-COMP-SECX-ZERO-KNOWLEDGE-018"]
  generationRule := "Generate the complete eight-axis SECX-019 product before observation access."
  grammarBoundary := "Every positive finite SECX-019 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "function-output-local-view-custody"
  exactResult := "SECX-019 uniquely retains function-output-local-view-custody, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Secure multiparty computation preserves the declared function output while each corrupted coalition view corresponds to an independently generated ideal view; inputs, outputs, leakage and corruption timing remain retained.", "secure_multiparty"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","secure_multiparty",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns secure multiparty computation and view custody and forbids omission or duplicate ownership."
  derivation := "Secure multiparty computation preserves the declared function output while each corrupted coalition view corresponds to an independently generated ideal view; inputs, outputs, leakage and corruption timing remain retained."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["secure multiparty computation and view custody"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry019
