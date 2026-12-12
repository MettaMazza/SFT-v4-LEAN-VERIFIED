import SFT.MathematicsTranslation.SecurityFormsCommon
import SFT.MathematicsTranslation.SecurityObservations
namespace SFT.MathematicsTranslation.SecurityForms.Entry004
def group := "SECX"
def slug := "one-way-transformation-and-inversion-resource"
def observed : Bool := SecurityObservations.observation 4
def spec : LawSpec where
  claimId := "SFT-COMP-SECX-ONE-WAY-RESOURCE-004"
  title := "One-way transformation and inversion resource"
  statement := "A transformation is one-way only relative to a registered input support, forward process, inversion process and resource bound; unrestricted finite enumeration remains an explicit inversion route and cannot be hidden."
  dependencies := ["SFT-MATH-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-INFO-HAND-CROSS-BRANCH-COMPLETENESS-006", "SFT-COMP-DISTX-COMPLETENESS-026", "SFT-COMP-SEC-ONE-WAYNESS-001", "SFT-COMP-SECX-INDISTINGUISHABILITY-003"]
  generationRule := "Generate the complete eight-axis SECX-004 product before observation access."
  grammarBoundary := "Every positive finite SECX-004 scheme, adversary, key, message, transcript, resource, success event and registered handoff boundary."
  dimensions := dimensions "bounded-inversion-resource-relation"
  exactResult := "SECX-004 uniquely retains bounded-inversion-resource-relation, complete adversarial custody, root forcing, post-registry execution and no extra rule."
  laws := ["A transformation is one-way only relative to a registered input support, forward process, inversion process and resource bound; unrestricted finite enumeration remains an explicit inversion route and cannot be hidden.", "one_way_resource"]
  inductionBase := "The least security experiment contains one scheme action, one adversarial view and one retained success relation."
  inductionStep := "Adding one key, message, query, transcript, adversary action or leakage coordinate preserves prior identities and generates every new lawful experiment exactly once."
  boundaryExclusions := ["no axiom, imported cryptographic theorem answer or target outcome selects the survivor", "host absence and artifact counters are not admitted numerical-zero objects", "no negative, irrational, imaginary, floating or completed-infinite proof scalar", "no hidden key, oracle, leakage channel, adversary action, resource or success event", "no toy execution silently exports to unrestricted practical security", "no failed route retires an obligation or changes protected authority"]
  witnesses := [⟨"exact-security-execution","one_way_resource",observed⟩, ⟨"complete-security-census","Every declared scheme, view, resource, attack and success row is retained.",observed⟩, ⟨"target-free","The survivor grammar is frozen before result access.",true⟩]
  why := "The frozen census separately owns one-way transformation and inversion resource and forbids omission or duplicate ownership."
  derivation := "A transformation is one-way only relative to a registered input support, forward process, inversion process and resource bound; unrestricted finite enumeration remains an explicit inversion route and cannot be hidden."
  check := "Enumerate 256 structural forms, reconstruct independently, replay the exact security experiment and reject four adverse controls."
  limitations := "The claim closes only its declared finite scheme and adversary grammar; practical and quantum transports require explicit handoffs."
  correspondenceTerms := ["one-way transformation and inversion resource"]
def registrationData := empiricalRegistration spec
end SFT.MathematicsTranslation.SecurityForms.Entry004
