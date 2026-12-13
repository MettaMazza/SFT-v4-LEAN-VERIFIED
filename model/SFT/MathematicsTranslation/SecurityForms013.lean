import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry013
def group := "SECX"
def slug := "commitment-hiding-and-binding"
def observed : Bool := SecurityObservations.observation 13
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-COMMITMENT-013"
  title := "Commitment hiding and binding"
  statement := "A commitment retains a public record and later opening; hiding concerns pre-opening views and binding concerns the absence of two accepted distinct openings within the complete declared support."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-COMMITMENT-001", "SFT-COMP-SECX-HASH-PROPERTIES-012"]
  generationRule := "Generate the complete eight-axis SECX-013 product before observation access."
  grammarBoundary := "Every positive finite SECX-013 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "hiding-binding-opening-ledger"
  exactResult := "SECX-013 uniquely retains hiding-binding-opening-ledger, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A commitment retains a public record and later opening; hiding concerns pre-opening views and binding concerns the absence of two accepted distinct openings within the complete declared support.", "commitment"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","commitment",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns commitment hiding and binding and forbids omission or duplicate ownership."
  derivation := "A commitment retains a public record and later opening; hiding concerns pre-opening views and binding concerns the absence of two accepted distinct openings within the complete declared support."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["commitment hiding and binding"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry013
