import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry023
def group := "SECX"
def slug := "post-quantum-security-reduction-boundary"
def observed : Bool := SecurityObservations.observation 23
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-POST-QUANTUM-BOUNDARY-023"
  title := "Post-quantum security reduction boundary"
  statement := "Post-quantum security requires the same claim under a separately registered quantum adversary, query and resource grammar plus a semantics-preserving reduction; classical resistance alone cannot select it."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-POST-QUANTUM-BOUNDARY-001", "SFT-COMP-SECX-SIDE-CHANNEL-HANDOFF-022"]
  generationRule := "Generate the complete eight-axis SECX-023 product before observation access."
  grammarBoundary := "Every positive finite SECX-023 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "quantum-resource-reduction-boundary"
  exactResult := "SECX-023 uniquely retains quantum-resource-reduction-boundary, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["Post-quantum security requires the same claim under a separately registered quantum adversary, query and resource grammar plus a semantics-preserving reduction; classical resistance alone cannot select it.", "post_quantum_boundary"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","post_quantum_boundary",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns post-quantum security reduction boundary and forbids omission or duplicate ownership."
  derivation := "Post-quantum security requires the same claim under a separately registered quantum adversary, query and resource grammar plus a semantics-preserving reduction; classical resistance alone cannot select it."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["post-quantum security reduction boundary"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry023
